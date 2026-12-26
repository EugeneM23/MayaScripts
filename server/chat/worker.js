// The Skeldar chat server: one Worker, one SQLite Durable Object "Studio" holding the whole studio.
// Spec: docs/superpowers/specs/2026-10-19-chat-messenger-design.md
import { DurableObject } from "cloudflare:workers";

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    // An invitation opened in a browser: it is the chat that lets in.
    if (/^\/join\/[0-9a-f]{24}$/.test(url.pathname)) {
      return new Response(`<!doctype html><meta charset="utf-8"><title>Skeldar</title>
<body style="background:#1b1c1f;color:#e8e6e3;font:16px 'Segoe UI',sans-serif;display:grid;place-items:center;height:90vh;text-align:center">
<div><h2>Приглашение в группу</h2><p>Отправьте себе эту ссылку в чат Skeldar (Maya или Unreal), например в «Избранное», и нажмите на неё там.</p></div>`,
        { headers: { "content-type": "text/html; charset=utf-8" } });
    }
    if (!url.pathname.startsWith("/v1/")) return json({ error: "not_found", text: "No such address" }, 404);
    const stub = env.STUDIO.get(env.STUDIO.idFromName("studio"));
    return stub.fetch(request);
  },
};

const NICK = /^[a-z0-9_]{3,24}$/;
const RESERVED = new Set(["admin", "skeldar", "system", "support", "root", "chat", "null", "undefined"]);
const DAY = 86400000;
const KEEP_EVENTS = 30 * DAY;
const TEXT_MAX = 4000;
const NAME_MAX = 40;
const GROUP_NAME_MAX = 60;
const GROUP_MAX = 50;
const ABOUT_MAX = 255;
const STATUS_MAX = 70;
// What everybody in a group may do; its owner and admins may do all of it. As it was before rights: anybody
// writes and pins, only the admin adds people and changes the group.
const RIGHTS = { write: true, add: false, pin: true, info: false };
const READS_KEEP = 30 * 86400000;       // how long it is known when somebody read a message
const AVATAR_MAX = 256 * 1024;
// Files (2026-10-22): one zip a file in R2, uploaded in equal parts, kept 30 days.
const PART = 16 * 1024 * 1024;
const FILE_MAX = 1024 * 1024 * 1024;
const FILE_KEEP = 30 * DAY;
const UPLOADS_EACH = 4;
// A scene, an fbx, a Pose Library card (a .pose / .anim folder, zipped), or a picture - 2026-10-22.
const FILE_NAME = /^[^\\/:*?"<>|\x00-\x1f.][^\\/:*?"<>|\x00-\x1f]{0,115}\.(ma|mb|fbx|pose|anim|png|jpe?g|ustash|mp4|m4v|mov|mkv|webm|avi|wmv|wav)$/i;
const FILE_KINDS = new Set(["scene", "fbx", "pose", "anim", "image", "unreal", "video", "voice"]);
// What a kind may be called, where it matters to whoever plays it.
const KIND_NAMES = { video: /\.(mp4|m4v|mov|mkv|webm|avi|wmv)$/i, voice: /\.wav$/i };
const WAVE_MAX = 128;       // a voice message's bars, each 0..31
const ALBUM = /^[0-9a-f]{8,32}$/;       // pictures and videos sent together carry one mark
const ALBUM_KINDS = new Set(["image", "video"]);
const ALBUM_MOST = 10;
// A file's preview (the card's still, a viewport snapshot, a picture shrunk): a JPEG/PNG in SQLite.
const THUMB_STATES = new Set(["uploading", "ready"]);
const FILES_LIST = 300;   // a person's files, a page
// Calls (2026-10-22): voice/video/screen through WebRTC between the members; the server keeps the
// call and relays the set-up messages. Spec: docs/superpowers/specs/2026-10-22-chat-calls-design.md
const CALL_MAX = 4;
const RING_MS = 45000;
const GONE_MS = 30000;
const SIGNAL_MAX = 64 * 1024;

function json(body, status = 200) {
  return new Response(JSON.stringify(body), {
    status, headers: { "content-type": "application/json; charset=utf-8" },
  });
}

class Refusal extends Error {
  constructor(code, text, status) { super(text); this.code = code; this.status = status; }
}
function refuse(code, text, status = 400) { throw new Refusal(code, text, status); }

function hex(bytes) { return [...bytes].map((b) => b.toString(16).padStart(2, "0")).join(""); }
function randomHex(n) { const b = new Uint8Array(n); crypto.getRandomValues(b); return hex(b); }
// A call's line in words, as maya_chat.calls.note_text has it (with the phone in front).
function callNoteText(note) {
  // «Пропущенный звонок», «Звонок · N с», «Звонок · N мин» (escaped: the file stays ASCII-safe)
  if (!note.answered) return "\u{1F4DE} Пропущенный звонок";
  const s = Math.max(0, Math.floor(Number(note.seconds) || 0));
  return "\u{1F4DE} Звонок · " + (s < 60 ? s + " с" : Math.floor(s / 60) + " мин");
}
function b64url(bytes) {
  return btoa(String.fromCharCode(...bytes)).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
}
async function sha256(text) {
  const d = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(text));
  return hex(new Uint8Array(d));
}
function clean(text, most) { return String(text ?? "").replace(/\s+$/u, "").replace(/^\s+/u, "").slice(0, most); }

const SCHEMA = [
  `CREATE TABLE IF NOT EXISTS users (id TEXT PRIMARY KEY, nick TEXT UNIQUE NOT NULL, name TEXT NOT NULL,
     token_hash TEXT UNIQUE NOT NULL, avatar BLOB, avatar_type TEXT, avatar_v INTEGER NOT NULL DEFAULT 0,
     created INTEGER NOT NULL, last_seen INTEGER NOT NULL DEFAULT 0)`,
  `CREATE TABLE IF NOT EXISTS friends (a TEXT NOT NULL, b TEXT NOT NULL, since INTEGER NOT NULL, PRIMARY KEY (a, b))`,
  `CREATE TABLE IF NOT EXISTS requests (from_id TEXT NOT NULL, to_id TEXT NOT NULL, at INTEGER NOT NULL,
     PRIMARY KEY (from_id, to_id))`,
  `CREATE TABLE IF NOT EXISTS chats (id TEXT PRIMARY KEY, kind TEXT NOT NULL, name TEXT NOT NULL DEFAULT '',
     admin TEXT, avatar BLOB, avatar_type TEXT, avatar_v INTEGER NOT NULL DEFAULT 0, created INTEGER NOT NULL,
     last_seq INTEGER NOT NULL DEFAULT 0)`,
  `CREATE TABLE IF NOT EXISTS members (chat TEXT NOT NULL, uid TEXT NOT NULL, joined INTEGER NOT NULL,
     read_upto INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (chat, uid))`,
  `CREATE INDEX IF NOT EXISTS members_uid ON members (uid)`,
  `CREATE TABLE IF NOT EXISTS messages (chat TEXT NOT NULL, seq INTEGER NOT NULL, id TEXT UNIQUE NOT NULL,
     from_id TEXT NOT NULL, cid TEXT NOT NULL, text TEXT NOT NULL, reply_to TEXT, at INTEGER NOT NULL,
     edited_at INTEGER, deleted INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (chat, seq))`,
  `CREATE UNIQUE INDEX IF NOT EXISTS messages_cid ON messages (from_id, cid)`,
  `CREATE TABLE IF NOT EXISTS events (seq INTEGER PRIMARY KEY AUTOINCREMENT, chat TEXT, uid TEXT,
     kind TEXT NOT NULL, payload TEXT NOT NULL, at INTEGER NOT NULL)`,
  `CREATE INDEX IF NOT EXISTS events_at ON events (at)`,
  `CREATE TABLE IF NOT EXISTS reactions (chat TEXT NOT NULL, msg TEXT NOT NULL, uid TEXT NOT NULL,
     emoji TEXT NOT NULL, at INTEGER NOT NULL, PRIMARY KEY (msg, uid, emoji))`,
  `CREATE INDEX IF NOT EXISTS reactions_chat ON reactions (chat)`,
  `CREATE TABLE IF NOT EXISTS files (id TEXT PRIMARY KEY, chat TEXT NOT NULL, uid TEXT NOT NULL, name TEXT NOT NULL,
     kind TEXT NOT NULL, bytes INTEGER NOT NULL, zip INTEGER NOT NULL, fps REAL, range TEXT, upload TEXT,
     parts TEXT NOT NULL DEFAULT '{}', state TEXT NOT NULL, msg TEXT, at INTEGER NOT NULL)`,
  `CREATE INDEX IF NOT EXISTS files_chat ON files (chat)`,
  `CREATE TABLE IF NOT EXISTS calls (id TEXT PRIMARY KEY, chat TEXT NOT NULL, by TEXT NOT NULL, kind TEXT NOT NULL,
     cid TEXT, state TEXT NOT NULL, started_at INTEGER NOT NULL, answered_at INTEGER, ended_at INTEGER)`,
  `CREATE INDEX IF NOT EXISTS calls_chat ON calls (chat, state)`,
  `CREATE TABLE IF NOT EXISTS call_members (call TEXT NOT NULL, uid TEXT NOT NULL, joined_at INTEGER NOT NULL,
     left_at INTEGER, gone_at INTEGER, declined INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (call, uid))`,
  `CREATE TABLE IF NOT EXISTS pins (chat TEXT NOT NULL, msg TEXT NOT NULL, by TEXT NOT NULL, at INTEGER NOT NULL,
     PRIMARY KEY (chat, msg))`,
  // Messages somebody deleted for themselves only.
  `CREATE TABLE IF NOT EXISTS hidden (uid TEXT NOT NULL, msg TEXT NOT NULL, chat TEXT NOT NULL, PRIMARY KEY (uid, msg))`,
  `CREATE INDEX IF NOT EXISTS hidden_chat ON hidden (chat)`,
  // One person's own of a chat. pin: when it was pinned, 0 not; mute: until when, 0 not, -1 for ever.
  `CREATE TABLE IF NOT EXISTS prefs (uid TEXT NOT NULL, chat TEXT NOT NULL, pin INTEGER NOT NULL DEFAULT 0,
     mute INTEGER NOT NULL DEFAULT 0, archived INTEGER NOT NULL DEFAULT 0, unread INTEGER NOT NULL DEFAULT 0,
     draft TEXT NOT NULL DEFAULT '', draft_at INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (uid, chat))`,
  `CREATE INDEX IF NOT EXISTS prefs_chat ON prefs (chat)`,
  // One person's folders, whole: [{id, name, chats: [chat id, ...]}, ...]
  `CREATE TABLE IF NOT EXISTS folders (uid TEXT PRIMARY KEY, list TEXT NOT NULL)`,
  // When somebody read a chat up to a message.
  `CREATE TABLE IF NOT EXISTS reads (chat TEXT NOT NULL, uid TEXT NOT NULL, upto INTEGER NOT NULL, at INTEGER NOT NULL,
     PRIMARY KEY (chat, uid, upto))`,
];
// The words of every message and its file's name, for the search; a row is the message's rowid.
const WORDS = (text) => `replace(replace(${text}, 'ё', 'е'), 'Ё', 'Е')`;
const FILE_OF = (id) => `COALESCE((SELECT ${WORDS("name")} FROM files WHERE id = ${id}), '')`;
const SEARCH = [
  `CREATE VIRTUAL TABLE IF NOT EXISTS words USING fts5(text, file, tokenize = 'unicode61 remove_diacritics 2')`,
  `CREATE TRIGGER IF NOT EXISTS words_in AFTER INSERT ON messages WHEN new.call IS NULL BEGIN
     INSERT INTO words (rowid, text, file) VALUES (new.rowid, ${WORDS("new.text")}, ${FILE_OF("new.file")}); END`,
  `CREATE TRIGGER IF NOT EXISTS words_up AFTER UPDATE OF text ON messages BEGIN
     UPDATE words SET text = ${WORDS("new.text")}, file = CASE WHEN new.deleted THEN '' ELSE file END WHERE rowid = new.rowid; END`,
  `CREATE TRIGGER IF NOT EXISTS words_out AFTER DELETE ON messages BEGIN DELETE FROM words WHERE rowid = old.rowid; END`,
];
const INVITE = /^[0-9a-f]{24}$/;
const FOUND_PAGE = 50;
const SAVED = "saved_";                 // a chat with oneself: this and the person's id
const CHAT_PINS = 10;
const FOLDERS_MAX = 20;
const FOLDER_NAME = 24;
const FOLDER_CHATS = 300;
const PINS_MAX = 100;
const AT_ONCE = 100;                    // messages forwarded or hidden by one frame
const QUOTE_MAX = 1000;
const VISIBLE = "id NOT IN (SELECT msg FROM hidden WHERE uid = ?)";
const REACTIONS_EACH = 8;
// An emoji: 1-16 UTF-16 units, no ASCII letter, digit or space.
const EMOJI = /^[^A-Za-z0-9\s]{1,16}$/u;

// A frame a message points at, as it is kept; null when it is not one. The message goes without it.
function spotOf(raw) {
  if (!raw || typeof raw !== "object" || !["unreal", "maya"].includes(raw.app)) return null;
  const name = clean(raw.name, 120);
  const number = (v) => typeof v === "number" && Number.isFinite(v) && Math.abs(v) < 1e7;
  if (!name || !number(raw.frame) || !number(raw.fps) || raw.fps <= 0 || raw.fps > 1000) return null;
  const out = { app: raw.app, name, path: clean(raw.path, 400), project: clean(raw.project, 80), frame: raw.frame, fps: raw.fps };
  if (number(raw.to) && raw.to > raw.frame) out.to = raw.to;
  return JSON.stringify(out);
}

export class Studio extends DurableObject {
  constructor(ctx, env) {
    super(ctx, env);
    this.sql = ctx.storage.sql;
    for (const statement of SCHEMA) this.sql.exec(statement);
    try { this.sql.exec("ALTER TABLE messages ADD COLUMN file TEXT"); } catch { /* there already */ }
    try { this.sql.exec("ALTER TABLE messages ADD COLUMN call TEXT"); } catch { /* there already */ }
    for (const column of ["thumb BLOB", "thumb_type TEXT", "thumb_v INTEGER NOT NULL DEFAULT 0", "sheet TEXT"]) {
      try { this.sql.exec("ALTER TABLE files ADD COLUMN " + column); } catch { /* there already */ }
    }
    // fwd: who wrote a forwarded message, {id, name}. quote: the part of the message replied to.
    for (const column of ["fwd TEXT", "quote TEXT"]) {
      try { this.sql.exec("ALTER TABLE messages ADD COLUMN " + column); } catch { /* there already */ }
    }
    // A forwarded file is a row of its own over the same object: object is the id it was uploaded under.
    try { this.sql.exec("ALTER TABLE files ADD COLUMN object TEXT"); } catch { /* there already */ }
    // media: {seconds, size: [w, h], wave: [...]} of a picture, a video, a voice message.
    try { this.sql.exec("ALTER TABLE files ADD COLUMN media TEXT"); } catch { /* there already */ }
    try { this.sql.exec("ALTER TABLE messages ADD COLUMN album TEXT"); } catch { /* there already */ }
    // spot: a frame of somebody's work, {app, name, path, project, frame, to, fps}.
    try { this.sql.exec("ALTER TABLE messages ADD COLUMN spot TEXT"); } catch { /* there already */ }
    // status: {emoji, text, until}. rights: what differs from RIGHTS. role: "admin" or nothing (the owner is chats.admin).
    for (const column of ["users ADD COLUMN status TEXT", "chats ADD COLUMN about TEXT NOT NULL DEFAULT ''",
                          "chats ADD COLUMN rights TEXT", "chats ADD COLUMN invite TEXT",
                          "members ADD COLUMN role TEXT NOT NULL DEFAULT ''"]) {
      try { this.sql.exec("ALTER TABLE " + column); } catch { /* there already */ }
    }
    for (const statement of SEARCH) this.sql.exec(statement);
    if (!this.sql.exec("SELECT rowid FROM words LIMIT 1").toArray().length) {
      this.sql.exec(`INSERT INTO words (rowid, text, file) SELECT rowid, ${WORDS("text")}, ${FILE_OF("messages.file")}
                     FROM messages WHERE call IS NULL AND deleted = 0`);
    }
    this.hits = new Map();
    ctx.setWebSocketAutoResponse(new WebSocketRequestResponsePair("ping", "pong"));
    ctx.blockConcurrencyWhile(async () => {
      if ((await ctx.storage.getAlarm()) == null) await ctx.storage.setAlarm(Date.now() + DAY);
    });
  }

  async fetch(request) {
    const url = new URL(request.url);
    try {
      const found = this.route(request.method, url.pathname);
      if (!found) refuse("not_found", "No such address", 404);
      const [handler, params, open] = found;
      const me = open ? null : await this.auth(request);
      if (me) this.limit(me.id + ":http", 30);
      return await handler.call(this, { request, url, params, me });
    } catch (e) {
      if (e instanceof Refusal) return json({ error: e.code, text: e.message }, e.status);
      return json({ error: "server", text: "The server failed: " + e.message }, 500);
    }
  }

  route(method, path) {
    for (const [m, pattern, name, open] of ROUTES) {
      if (m !== method) continue;
      const hit = path.match(pattern);
      if (hit) return [this[name], hit.slice(1), !!open];
    }
    return null;
  }

  async auth(request) {
    const header = request.headers.get("authorization") || "";
    const token = header.startsWith("Bearer ") ? header.slice(7).trim() : "";
    if (!token) refuse("bad_token", "Sign in first", 401);
    const row = this.sql.exec("SELECT * FROM users WHERE token_hash = ?", await sha256(token)).toArray()[0];
    if (!row) refuse("bad_token", "This sign-in code is not valid", 401);
    return row;
  }

  limit(key, most) {
    const now = Date.now();
    const recent = (this.hits.get(key) || []).filter((t) => now - t < 10000);
    if (recent.length >= most) refuse("too_many", "Too fast - wait a few seconds", 429);
    recent.push(now);
    this.hits.set(key, recent);
  }

  async body(request) {
    try { return await request.json(); } catch { refuse("bad_request", "The request is not JSON"); }
  }

  user(row) { return { id: row.id, nick: row.nick, name: row.name, avatar_v: row.avatar_v, status: this.statusOf(row) }; }

  statusOf(row) {
    const s = row.status ? JSON.parse(row.status) : null;
    return s && (!s.until || s.until > Date.now()) ? s : null;
  }

  userById(id) {
    const row = this.sql.exec("SELECT * FROM users WHERE id = ?", id).toArray()[0];
    if (!row) refuse("no_user", "No such person", 404);
    return row;
  }

  // ---------------------------------------------------------------- events
  // An event goes to a chat's members (chat), one user (uid), or everybody (neither).
  emit({ chat = null, uid = null, kind, payload }) {
    const row = this.sql.exec(
      "INSERT INTO events (chat, uid, kind, payload, at) VALUES (?, ?, ?, ?, ?) RETURNING seq",
      chat, uid, kind, JSON.stringify(payload), Date.now()).one();
    const event = { seq: row.seq, kind, ...payload };
    if (chat) this.deliver(event, this.memberIds(chat));
    else if (uid) this.deliver(event, [uid]);
    else this.deliver(event, null);
    return row.seq;
  }

  deliver(event, uids) {
    const text = JSON.stringify(event);
    const sockets = uids === null ? this.ctx.getWebSockets() : [...new Set(uids)].flatMap((u) => this.ctx.getWebSockets(u));
    for (const ws of sockets) { try { ws.send(text); } catch { /* a closing socket */ } }
  }

  memberIds(chat) { return this.sql.exec("SELECT uid FROM members WHERE chat = ?", chat).toArray().map((r) => r.uid); }

  friendIds(uid) {
    return this.sql.exec("SELECT b AS id FROM friends WHERE a = ? UNION SELECT a AS id FROM friends WHERE b = ?", uid, uid)
      .toArray().map((r) => r.id);
  }

  presence(uid) {
    const row = this.sql.exec("SELECT last_seen FROM users WHERE id = ?", uid).toArray()[0];
    return { online: this.ctx.getWebSockets(uid).length > 0, last_seen: row ? row.last_seen : 0 };
  }

  // The one alarm serves two clocks: the daily sweep (daily_at) and the calls' deadlines.
  async alarm() {
    const now = Date.now();
    try { this.sweepCalls(now); } catch { /* the daily sweep still runs */ }
    let daily = (await this.ctx.storage.get("daily_at")) ?? 0;
    if (daily <= now) {
      this.sql.exec("DELETE FROM events WHERE at < ?", now - KEEP_EVENTS);
      this.sql.exec("DELETE FROM reads WHERE at < ?", now - READS_KEEP);
      try { await this.sweepFiles(now); } catch { /* the next alarm tries again */ }
      daily = now + DAY;
      await this.ctx.storage.put("daily_at", daily);
    }
    const next = this.nextCallDeadline(now);
    await this.ctx.storage.setAlarm(next != null ? Math.min(daily, next) : daily);
  }

  // ---------------------------------------------------------------- files (R2)
  bucket() {
    if (!this.env || !this.env.FILES) refuse("no_files", "Files are not set up on this server", 503);
    return this.env.FILES;
  }

  fileRow(id) {
    const row = this.sql.exec("SELECT * FROM files WHERE id = ?", String(id ?? "")).toArray()[0];
    if (!row) refuse("no_file", "No such file", 404);
    return row;
  }

  fileView(id) {
    const row = this.sql.exec(
      "SELECT id, name, kind, bytes, zip, fps, range, state, thumb_v, sheet, media FROM files WHERE id = ?", id).toArray()[0];
    if (!row) return null;
    let range = null;
    try { range = row.range ? JSON.parse(row.range) : null; } catch { range = null; }
    let sheet = null;
    try { sheet = row.sheet ? JSON.parse(row.sheet) : null; } catch { sheet = null; }
    return { id: row.id, name: row.name, kind: row.kind, bytes: row.bytes, zip: row.zip,
             fps: row.fps, range, expired: row.state === "expired", thumb_v: row.thumb_v || 0, sheet,
             media: row.media ? JSON.parse(row.media) : null };
  }

  // How long, how large, how loud: only what is whole; nothing of it is null.
  media(raw) {
    if (!raw || typeof raw !== "object") return null;
    const out = {};
    const seconds = Number(raw.seconds);
    if (Number.isFinite(seconds) && seconds > 0 && seconds <= DAY / 1000) out.seconds = Math.round(seconds * 1000) / 1000;
    const whole = (v, most) => Number.isInteger(v) && v >= 0 && v <= most;
    if (Array.isArray(raw.size) && raw.size.length === 2 && raw.size.every((v) => whole(v, 32768) && v > 0)) out.size = raw.size;
    if (Array.isArray(raw.wave) && raw.wave.length && raw.wave.length <= WAVE_MAX && raw.wave.every((v) => whole(v, 31))) out.wave = raw.wave;
    return Object.keys(out).length ? JSON.stringify(out) : null;
  }

  partsOf(row) { return Math.max(1, Math.ceil(row.zip / PART)); }

  // The object (or the unfinished upload) and the row gone; never fails.
  async dropFile(row) {
    this.sql.exec("DELETE FROM files WHERE id = ?", row.id);
    if (!(row.upload && row.state === "uploading")) return this.release(row);
    try { await this.bucket().resumeMultipartUpload("f/" + row.id, row.upload).abort(); } catch { /* already gone */ }
  }

  objectOf(row) { return row.object || row.id; }

  // The object goes with the last row that still needs it: forwarded messages share one.
  async release(row) {
    const object = this.objectOf(row);
    if (this.sql.exec("SELECT 1 FROM files WHERE COALESCE(object, id) = ? AND state != 'expired'", object).toArray().length) return;
    try { await this.bucket().delete("f/" + object); } catch { /* already gone */ }
  }

  async sweepFiles(now) {
    if (!this.env || !this.env.FILES) return;
    for (const row of this.sql.exec("SELECT * FROM files WHERE state = 'attached' AND at < ?", now - FILE_KEEP).toArray()) {
      this.sql.exec("UPDATE files SET state = 'expired' WHERE id = ?", row.id);
      await this.release(row);
    }
    const doomed = this.sql.exec(
      `SELECT * FROM files WHERE (state IN ('uploading', 'ready') AND at < ?)
         OR chat NOT IN (SELECT id FROM chats)
         OR (state IN ('attached', 'expired') AND (msg IS NULL OR msg NOT IN (SELECT id FROM messages WHERE deleted = 0)))`,
      now - DAY).toArray();
    for (const row of doomed) await this.dropFile(row);
  }

  async fileStart({ request, me }) {
    const bucket = this.bucket();
    const b = await this.body(request);
    const chat = String(b.chat ?? "");
    this.writable(chat, me);
    const name = String(b.name ?? "").trim();
    if (!FILE_NAME.test(name)) refuse("bad_name", "A file is a .ma, .mb, .fbx, a pose card, a picture, a video, a voice message or Unreal assets with a plain name");
    const kind = String(b.kind ?? "");
    if (!FILE_KINDS.has(kind)) refuse("bad_request", "A file is a scene, an fbx, a pose card, a picture, a video, a voice message or Unreal assets");
    if (KIND_NAMES[kind] && !KIND_NAMES[kind].test(name)) refuse("bad_name", "That is not a name of a " + kind);
    const zip = Number(b.zip);
    const bytes = Number(b.bytes);
    if (!Number.isInteger(zip) || zip < 1) refuse("bad_request", "The zip's size is missing");
    if (zip > FILE_MAX) refuse("too_big", "A file is at most 1 GB zipped", 413);
    if (!Number.isInteger(bytes) || bytes < 0) refuse("bad_request", "The file's size is missing");
    const open = this.sql.exec("SELECT COUNT(*) AS n FROM files WHERE uid = ? AND state IN ('uploading', 'ready')", me.id).one().n;
    if (open >= UPLOADS_EACH) refuse("too_many", "At most " + UPLOADS_EACH + " files on the way at once", 429);
    const fps = b.fps !== null && b.fps !== undefined && Number.isFinite(Number(b.fps)) ? Number(b.fps) : null;
    const range = Array.isArray(b.range) && b.range.length === 2 && b.range.every((v) => Number.isFinite(Number(v)))
      ? JSON.stringify(b.range.map(Number)) : null;
    const id = randomHex(8);
    const upload = await bucket.createMultipartUpload("f/" + id, { httpMetadata: { contentType: "application/zip" } });
    this.sql.exec(`INSERT INTO files (id, chat, uid, name, kind, bytes, zip, fps, range, upload, state, at, media)
                   VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'uploading', ?, ?)`,
      id, chat, me.id, name, kind, bytes, zip, fps, range, upload.uploadId, Date.now(), this.media(b.media));
    return json({ id, part_size: PART, parts: Math.max(1, Math.ceil(zip / PART)) });
  }

  mineUploading(id, me) {
    const row = this.fileRow(id);
    if (row.uid !== me.id) refuse("not_yours", "Only your own upload", 403);
    if (row.state !== "uploading") refuse("not_uploading", "That file is not being uploaded", 409);
    return row;
  }

  async filePart({ request, me, params }) {
    const bucket = this.bucket();
    const row = this.mineUploading(params[0], me);
    const n = Number(params[1]);
    const count = this.partsOf(row);
    if (!(n >= 1 && n <= count)) refuse("bad_part", "No such part");
    const want = n < count ? PART : row.zip - PART * (count - 1);
    const body = await request.arrayBuffer();
    if (body.byteLength !== want) refuse("bad_part", "Part " + n + " is " + want + " bytes, not " + body.byteLength);
    const part = await bucket.resumeMultipartUpload("f/" + row.id, row.upload).uploadPart(n, body);
    const fresh = this.fileRow(row.id);
    const parts = JSON.parse(fresh.parts || "{}");
    parts[n] = part.etag;
    this.sql.exec("UPDATE files SET parts = ? WHERE id = ?", JSON.stringify(parts), row.id);
    return json({ ok: true, part: n });
  }

  async fileComplete({ me, params }) {
    const bucket = this.bucket();
    const row = this.mineUploading(params[0], me);
    const parts = JSON.parse(row.parts || "{}");
    const count = this.partsOf(row);
    const list = [];
    for (let n = 1; n <= count; n++) {
      if (!parts[n]) refuse("missing_part", "Part " + n + " has not arrived", 409);
      list.push({ partNumber: n, etag: parts[n] });
    }
    const object = await bucket.resumeMultipartUpload("f/" + row.id, row.upload).complete(list);
    if (object && object.size !== row.zip) {
      await this.dropFile({ ...row, state: "ready" });
      refuse("bad_size", "The file arrived the wrong size", 409);
    }
    this.sql.exec("UPDATE files SET state = 'ready', upload = NULL WHERE id = ?", row.id);
    return json({ id: row.id, state: "ready" });
  }

  async fileCancel({ me, params }) {
    const row = this.fileRow(params[0]);
    if (row.uid !== me.id) refuse("not_yours", "Only your own upload", 403);
    if (row.state === "attached" || row.state === "expired") refuse("attached", "Delete its message instead", 409);
    await this.dropFile(row);
    return json({ ok: true });
  }

  // The sender's preview, while the file is on its way (before its message is sent).
  async fileThumbPut({ request, me, params }) {
    const row = this.fileRow(params[0]);
    if (row.uid !== me.id) refuse("not_yours", "Only your own file", 403);
    if (!THUMB_STATES.has(row.state)) refuse("attached", "The preview goes with the upload", 409);
    const { bytes, type } = await this.picture(request);
    // An animation's preview is a sheet of square cells: its grid rides the query.
    const q = new URL(request.url).searchParams;
    let sheet = null;
    const cells = Number(q.get("cells")), columns = Number(q.get("columns"));
    if (Number.isInteger(cells) && cells >= 2 && cells <= 400 && Number.isInteger(columns) && columns >= 1 && columns <= cells) {
      const step = Number(q.get("step")), fps = Number(q.get("fps"));
      sheet = JSON.stringify({ cells, columns, step: Number.isInteger(step) && step >= 1 ? step : 1,
                               fps: Number.isFinite(fps) && fps > 0 && fps <= 240 ? fps : 30 });
    }
    this.sql.exec("UPDATE files SET thumb = ?, thumb_type = ?, thumb_v = thumb_v + 1, sheet = ? WHERE id = ?",
      bytes, type, sheet, row.id);
    return json({ id: row.id, thumb_v: (row.thumb_v || 0) + 1 });
  }

  fileThumbGet({ me, params }) {
    const row = this.sql.exec("SELECT chat, uid, state, thumb, thumb_type FROM files WHERE id = ?",
      String(params[0] ?? "")).toArray()[0];
    if (!row) refuse("no_file", "No such file", 404);
    this.member(row.chat, me.id);
    if (row.state !== "attached" && row.state !== "expired" && row.uid !== me.id) refuse("no_file", "No such file", 404);
    return this.servePicture(row.thumb, row.thumb_type);
  }

  async fileGet({ me, params }) {
    const bucket = this.bucket();
    const row = this.fileRow(params[0]);
    this.member(row.chat, me.id);
    if (row.state === "expired") refuse("expired", "This file has expired", 410);
    if (row.state !== "attached" && row.uid !== me.id) refuse("no_file", "No such file", 404);
    if (row.state === "uploading") refuse("not_ready", "The file is still uploading", 409);
    const object = await bucket.get("f/" + this.objectOf(row));
    if (!object) refuse("expired", "This file has expired", 410);
    return new Response(object.body, { headers: {
      "content-type": "application/zip", "content-length": String(object.size),
      "cache-control": "private, no-store" } });
  }

  // ---------------------------------------------------------------- routes: sign-in
  health() { return json({ ok: true }); }

  async register({ request }) {
    this.limit("ip:" + (request.headers.get("cf-connecting-ip") || "?"), 20);
    const b = await this.body(request);
    const nick = String(b.nick ?? "").trim().toLowerCase();
    if (!NICK.test(nick)) refuse("bad_nick", "A nick is 3-24 letters a-z, digits or _");
    if (RESERVED.has(nick) || this.sql.exec("SELECT 1 FROM users WHERE nick = ?", nick).toArray().length) {
      refuse("nick_taken", "@" + nick + " is taken", 409);
    }
    const bytes = new Uint8Array(32);
    crypto.getRandomValues(bytes);
    const token = "skc_" + b64url(bytes);
    const id = randomHex(8);
    const name = clean(b.name, NAME_MAX) || nick;
    this.sql.exec("INSERT INTO users (id, nick, name, token_hash, created) VALUES (?, ?, ?, ?, ?)",
      id, nick, name, await sha256(token), Date.now());
    const user = { id, nick, name, avatar_v: 0 };
    // Everybody's list gains the newcomer at once (there are no friends to ask).
    this.emit({ kind: "user", payload: { user: { ...user, online: false, last_seen: 0 } } });
    return json({ token, user });
  }

  getMe({ me }) { return json(this.user(me)); }

  deleteMe({ me }) {
    this.forget(me.id);
    return json({ ok: true });
  }

  forget(uid) {
    for (const ws of this.ctx.getWebSockets(uid)) { try { ws.close(1000, "account deleted"); } catch { /* gone */ } }
    for (const r of this.sql.exec("SELECT chat FROM members WHERE uid = ?", uid).toArray()) this.leave(r.chat, uid);
    this.sql.exec("DELETE FROM friends WHERE a = ? OR b = ?", uid, uid);
    this.sql.exec("DELETE FROM reactions WHERE uid = ?", uid);
    this.sql.exec("DELETE FROM hidden WHERE uid = ?", uid);
    this.sql.exec("DELETE FROM prefs WHERE uid = ?", uid);
    this.sql.exec("DELETE FROM folders WHERE uid = ?", uid);
    this.sql.exec("DELETE FROM reads WHERE uid = ?", uid);
    this.sql.exec("DELETE FROM requests WHERE from_id = ? OR to_id = ?", uid, uid);
    this.sql.exec("DELETE FROM users WHERE id = ?", uid);
    this.emit({ kind: "user_gone", payload: { user_id: uid } });
  }

  // ---------------------------------------------------------------- routes: profile
  async patchMe({ request, me }) {
    const b = await this.body(request);
    if (b.name !== undefined || b.status === undefined) {
      const name = clean(b.name, NAME_MAX);
      if (!name) refuse("bad_name", "A name cannot be empty");
      this.sql.exec("UPDATE users SET name = ? WHERE id = ?", name, me.id);
    }
    if (b.status !== undefined) {
      // {emoji, text, until: ms or 0 for as long as it stands}; null or an empty one takes it off.
      const emoji = String(b.status?.emoji ?? "");
      if (emoji && !EMOJI.test(emoji)) refuse("bad_status", "A status has one emoji");
      const text = clean(b.status?.text, STATUS_MAX).replace(/\s+/gu, " ");
      const until = Number(b.status?.until ?? 0);
      if (!Number.isSafeInteger(until) || until < 0) refuse("bad_status", "Until when?");
      this.sql.exec("UPDATE users SET status = ? WHERE id = ?", emoji || text ? JSON.stringify({ emoji, text, until }) : null, me.id);
    }
    const user = this.user(this.userById(me.id));
    this.emit({ kind: "user", payload: { user } });
    return json(user);
  }

  async picture(request) {
    const bytes = new Uint8Array(await request.arrayBuffer());
    if (bytes.length > AVATAR_MAX) refuse("too_big", "A picture is at most 256 KB", 413);
    if (bytes[0] === 0xff && bytes[1] === 0xd8 && bytes[2] === 0xff) return { bytes, type: "image/jpeg" };
    if (bytes[0] === 0x89 && bytes[1] === 0x50 && bytes[2] === 0x4e && bytes[3] === 0x47) return { bytes, type: "image/png" };
    refuse("bad_picture", "A picture is a JPEG or a PNG");
  }

  servePicture(bytes, type) {
    if (!bytes) refuse("no_picture", "No picture", 404);
    return new Response(bytes, { headers: { "content-type": type, "cache-control": "private, max-age=31536000" } });
  }

  async putMyAvatar({ request, me }) {
    const { bytes, type } = await this.picture(request);
    this.sql.exec("UPDATE users SET avatar = ?, avatar_type = ?, avatar_v = avatar_v + 1 WHERE id = ?", bytes, type, me.id);
    const user = this.user(this.userById(me.id));
    this.emit({ kind: "user", payload: { user } });
    return json(user);
  }

  userAvatar({ params }) {
    const row = this.userById(params[0]);
    return this.servePicture(row.avatar, row.avatar_type);
  }

  // ---------------------------------------------------------------- routes: friends
  areFriends(a, b) {
    const [x, y] = a < b ? [a, b] : [b, a];
    return this.sql.exec("SELECT 1 FROM friends WHERE a = ? AND b = ?", x, y).toArray().length > 0;
  }

  relation(me, other) {
    if (this.areFriends(me, other)) return "friend";
    if (this.sql.exec("SELECT 1 FROM requests WHERE from_id = ? AND to_id = ?", other, me).toArray().length) return "incoming";
    if (this.sql.exec("SELECT 1 FROM requests WHERE from_id = ? AND to_id = ?", me, other).toArray().length) return "outgoing";
    return null;
  }

  withPresence(row) { return { ...this.user(row), ...this.presence(row.id) }; }

  searchUsers({ url, me }) {
    const q = String(url.searchParams.get("q") || "").trim().toLowerCase().replace(/^@/, "");
    if (q.length < 1) return json({ users: [] });
    const like = q.replace(/[\\%_]/g, (c) => "\\" + c) + "%";
    const rows = this.sql.exec("SELECT * FROM users WHERE nick LIKE ? ESCAPE '\\' AND id != ? ORDER BY nick LIMIT 20", like, me.id).toArray();
    return json({ users: rows.map((r) => ({ ...this.user(r), relation: this.relation(me.id, r.id) })) });
  }

  // Connection servers for a call: Cloudflare TURN credentials when the server holds a TURN key,
  // else Cloudflare's STUN alone.
  async turn({ me }) {
    const stun = [{ urls: ["stun:stun.cloudflare.com:3478"] }];
    const id = this.env && this.env.TURN_KEY_ID;
    const token = this.env && this.env.TURN_KEY_TOKEN;
    if (!id || !token) return json({ ice_servers: stun, ttl: 86400, turn: false });
    try {
      const r = await fetch(`https://rtc.live.cloudflare.com/v1/turn/keys/${id}/credentials/generate-ice-servers`, {
        method: "POST", headers: { authorization: "Bearer " + token, "content-type": "application/json" },
        body: JSON.stringify({ ttl: 86400 }) });
      if (!r.ok) throw new Error("HTTP " + r.status);
      const body = await r.json();
      const servers = [].concat(body.iceServers || []).map((s) => ({ ...s,
        urls: [].concat(s.urls || []).filter((u) => !/:53(\?|$)/.test(u)) })).filter((s) => s.urls.length);
      return json({ ice_servers: servers, ttl: 86400, turn: true });
    } catch (e) {
      return json({ ice_servers: stun, ttl: 3600, turn: false, text: "TURN unavailable: " + e.message });
    }
  }

  // Everybody in the studio but me: who they are, whether they are online, and how they stand to me.
  people({ me }) {
    const rows = this.sql.exec("SELECT * FROM users WHERE id != ? ORDER BY nick LIMIT 2000", me.id).toArray();
    return json({ users: rows.map((r) => ({ ...this.withPresence(r), relation: this.relation(me.id, r.id) })) });
  }

  // A person's files (2026-10-22: «нажать на аватар пользователя ... список всех файлов»): every
  // file the two of us passed each other - sent by either of us in a chat we are both in (on my own
  // card: everything I sent) - newest first, at most FILES_LIST; `before` (ms) pages back. The first
  // build listed only what THEY sent, so the card of the person I had just sent a scene to read 0
  // («Отправил в чат сцену нажимаю на аватарку ... 0 сцен»).
  personFiles({ url, me, params }) {
    const who = this.userById(params[0]);
    const before = Number(url.searchParams.get("before"));
    const until = Number.isFinite(before) && before > 0 ? before : 8.64e15;
    const rows = this.sql.exec(
      `SELECT m.id AS msg, m.chat AS chat, m.seq AS seq, m.at AS at, m.text AS text, m.file AS file,
              m.from_id AS from_id, c.kind AS chat_kind, c.name AS chat_name
         FROM messages m JOIN members me ON me.chat = m.chat AND me.uid = ?
                         JOIN members it ON it.chat = m.chat AND it.uid = ?
                         JOIN chats c ON c.id = m.chat
        WHERE m.from_id IN (?, ?) AND m.deleted = 0 AND m.file IS NOT NULL AND m.at < ?
          AND m.id NOT IN (SELECT msg FROM hidden WHERE uid = ?)
        ORDER BY m.at DESC LIMIT ?`, me.id, who.id, me.id, who.id, until, me.id, FILES_LIST).toArray();
    const files = [];
    for (const r of rows) {
      const file = this.fileView(r.file);
      if (!file) continue;
      files.push({ msg: r.msg, chat: r.chat, seq: r.seq, at: r.at, text: r.text, file, from_id: r.from_id,
                   chat_kind: r.chat_kind, chat_name: r.chat_name });
    }
    return json({ user: this.withPresence(this.userById(who.id)), files, more: rows.length === FILES_LIST });
  }

  friends({ me }) {
    const pick = (sql, ...args) => this.sql.exec(sql, ...args).toArray().map((r) => this.withPresence(r));
    return json({
      friends: this.friendIds(me.id).map((id) => this.withPresence(this.userById(id))),
      incoming: pick("SELECT u.* FROM requests r JOIN users u ON u.id = r.from_id WHERE r.to_id = ? ORDER BY r.at", me.id),
      outgoing: pick("SELECT u.* FROM requests r JOIN users u ON u.id = r.to_id WHERE r.from_id = ? ORDER BY r.at", me.id),
    });
  }

  befriend(a, b) {
    const [x, y] = a < b ? [a, b] : [b, a];
    this.sql.exec("DELETE FROM requests WHERE (from_id = ? AND to_id = ?) OR (from_id = ? AND to_id = ?)", a, b, b, a);
    this.sql.exec("INSERT OR IGNORE INTO friends (a, b, since) VALUES (?, ?, ?)", x, y, Date.now());
    this.emit({ uid: a, kind: "friend_added", payload: { user: this.withPresence(this.userById(b)) } });
    this.emit({ uid: b, kind: "friend_added", payload: { user: this.withPresence(this.userById(a)) } });
  }

  async requestFriend({ request, me }) {
    const b = await this.body(request);
    const nick = String(b.nick ?? "").trim().toLowerCase().replace(/^@/, "");
    const other = this.sql.exec("SELECT * FROM users WHERE nick = ?", nick).toArray()[0];
    if (!other) refuse("no_user", "Nobody is called @" + nick, 404);
    if (other.id === me.id) refuse("self", "That is you");
    const rel = this.relation(me.id, other.id);
    if (rel === "friend") return json({ state: "friends" });
    if (rel === "incoming") { this.befriend(me.id, other.id); return json({ state: "friends" }); }
    if (rel !== "outgoing") {
      this.sql.exec("INSERT INTO requests (from_id, to_id, at) VALUES (?, ?, ?)", me.id, other.id, Date.now());
      this.emit({ uid: other.id, kind: "friend_request", payload: { user: this.withPresence(me) } });
      this.emit({ uid: me.id, kind: "request_sent", payload: { user: this.withPresence(other) } });
    }
    return json({ state: "requested" });
  }

  async answerRequest({ request, me, params }) {
    const b = await this.body(request);
    const other = this.userById(String(b.user ?? ""));
    const action = params[0];
    const [from, to] = action === "cancel" ? [me.id, other.id] : [other.id, me.id];
    if (!this.sql.exec("SELECT 1 FROM requests WHERE from_id = ? AND to_id = ?", from, to).toArray().length) {
      refuse("no_request", "There is no such request", 404);
    }
    if (action === "accept") { this.befriend(me.id, other.id); return json({ ok: true }); }
    this.sql.exec("DELETE FROM requests WHERE from_id = ? AND to_id = ?", from, to);
    for (const uid of [from, to]) this.emit({ uid, kind: "request_cancelled", payload: { from_id: from, to_id: to } });
    return json({ ok: true });
  }

  unfriend({ me, params }) {
    const other = this.userById(params[0]);
    const [x, y] = me.id < other.id ? [me.id, other.id] : [other.id, me.id];
    this.sql.exec("DELETE FROM friends WHERE a = ? AND b = ?", x, y);
    this.emit({ uid: me.id, kind: "friend_removed", payload: { user_id: other.id } });
    this.emit({ uid: other.id, kind: "friend_removed", payload: { user_id: me.id } });
    return json({ ok: true });
  }

  // ---------------------------------------------------------------- routes: chats
  chatRow(id) {
    const row = this.sql.exec("SELECT * FROM chats WHERE id = ?", id).toArray()[0];
    if (!row) refuse("no_chat", "No such chat", 404);
    return row;
  }

  member(chat, uid) {
    const row = this.sql.exec("SELECT * FROM members WHERE chat = ? AND uid = ?", chat, uid).toArray()[0];
    if (!row) refuse("not_member", "You are not in this chat", 403);
    return row;
  }

  messageView(r, reactions) {
    const out = { id: r.id, chat: r.chat, seq: r.seq, from_id: r.from_id, cid: r.cid,
                  text: r.deleted ? "" : r.text, reply_to: r.reply_to, at: r.at, edited_at: r.edited_at,
                  deleted: !!r.deleted, file: r.file && !r.deleted ? this.fileView(r.file) : null,
                  call: r.call ? JSON.parse(r.call) : null,
                  fwd: r.fwd && !r.deleted ? JSON.parse(r.fwd) : null, quote: r.deleted ? null : r.quote ?? null,
                  album: r.deleted ? null : r.album ?? null,
                  spot: r.spot && !r.deleted ? JSON.parse(r.spot) : null };
    out.reactions = reactions ? (reactions.get(r.id) || {}) : this.reactionsOf([r.id]).get(r.id) || {};
    return out;
  }

  // {message id: {emoji: [user id, ...]}} for these messages, each emoji's people in reaction order.
  reactionsOf(ids) {
    const out = new Map();
    for (let i = 0; i < ids.length; i += 90) {
      const part = ids.slice(i, i + 90);
      if (!part.length) continue;
      const rows = this.sql.exec(
        `SELECT msg, uid, emoji FROM reactions WHERE msg IN (${part.map(() => "?").join(",")}) ORDER BY at, uid`,
        ...part).toArray();
      for (const r of rows) {
        const m = out.get(r.msg) || {};
        (m[r.emoji] = m[r.emoji] || []).push(r.uid);
        out.set(r.msg, m);
      }
    }
    return out;
  }

  shared(chat) {
    const row = this.chatRow(chat);
    const members = this.sql.exec(
      "SELECT u.*, m.joined, m.role FROM members m JOIN users u ON u.id = m.uid WHERE m.chat = ? ORDER BY m.joined, u.nick", chat)
      .toArray().map((r) => ({ ...this.withPresence(r), joined: r.joined, role: r.role }));
    return { id: row.id, kind: row.kind, name: row.name, admin: row.admin, avatar_v: row.avatar_v, members,
             about: row.about, rights: this.rightsOf(row) };
  }

  // What one person sees of a chat's end: what they deleted for themselves is not there.
  tail(chat, uid) {
    const mine = this.member(chat, uid);
    const last = this.sql.exec(`SELECT * FROM messages WHERE chat = ? AND ${VISIBLE} ORDER BY seq DESC LIMIT 1`, chat, uid).toArray()[0];
    const unread = this.sql.exec(
      `SELECT COUNT(*) AS n FROM messages WHERE chat = ? AND seq > ? AND from_id != ? AND deleted = 0 AND ${VISIBLE}`,
      chat, mine.read_upto, uid, uid).one().n;
    return { last: last ? this.messageView(last) : null, unread, read_upto: mine.read_upto,
             mentions: unread ? this.mentions(chat, uid, mine.read_upto) : 0 };
  }

  // How many of the unread name this person: @nick.
  mentions(chat, uid, after) {
    const nick = this.sql.exec("SELECT nick FROM users WHERE id = ?", uid).toArray()[0]?.nick;
    if (!nick) return 0;
    const at = new RegExp("(^|[^\\w@])@" + nick + "(?!\\w)", "i");
    return this.sql.exec(
      `SELECT text FROM messages WHERE chat = ? AND seq > ? AND from_id != ? AND deleted = 0 AND text LIKE '%@%' AND ${VISIBLE}`,
      chat, after, uid, uid).toArray().filter((r) => at.test(r.text)).length;
  }

  view(chat, uid) {
    const pins = this.sql.exec(
      `SELECT * FROM messages WHERE id IN (SELECT msg FROM pins WHERE chat = ?) AND deleted = 0 AND ${VISIBLE} ORDER BY seq`,
      chat, uid).toArray();
    const reactions = this.reactionsOf(pins.map((r) => r.id));
    const own = this.prefRow(chat, uid);
    return { ...this.shared(chat), ...this.tail(chat, uid), pins: pins.map((r) => this.messageView(r, reactions)),
             prefs: this.prefView(own), draft: { text: own.draft, at: own.draft_at } };
  }

  // ---------------------------------------------------------------- one person's own of a chat
  prefRow(chat, uid) {
    return this.sql.exec("SELECT * FROM prefs WHERE uid = ? AND chat = ?", uid, chat).toArray()[0]
      || { pin: 0, mute: 0, archived: 0, unread: 0, draft: "", draft_at: 0 };
  }

  prefView(r) { return { pin: r.pin, mute: r.mute, archived: !!r.archived, unread: !!r.unread }; }

  setPrefs(chat, uid, change) {
    const was = this.prefRow(chat, uid);
    const now = { ...was, ...change };
    if (["pin", "mute", "archived", "unread"].every((k) => was[k] === now[k])) return;
    this.sql.exec(`INSERT INTO prefs (uid, chat, pin, mute, archived, unread) VALUES (?, ?, ?, ?, ?, ?)
                   ON CONFLICT (uid, chat) DO UPDATE SET pin = excluded.pin, mute = excluded.mute,
                     archived = excluded.archived, unread = excluded.unread`,
      uid, chat, now.pin, now.mute, now.archived, now.unread);
    this.emit({ uid, kind: "prefs", payload: { chat_id: chat, prefs: this.prefView(now) } });
  }

  // {chat, pin?: bool, mute?: until (ms), -1 for ever, 0 not, archived?: bool, unread?: bool}: what is named changes.
  onPrefs(ws, me, msg) {
    const chat = String(msg.chat ?? "");
    this.member(chat, me.id);
    this.limit(me.id + ":prefs", 40);
    const change = {};
    if (typeof msg.pin === "boolean") {
      const has = this.prefRow(chat, me.id).pin;
      if (msg.pin && !has) {
        const n = this.sql.exec("SELECT COUNT(*) AS n FROM prefs WHERE uid = ? AND pin > 0", me.id).one().n;
        if (n >= CHAT_PINS) refuse("too_many", "At most " + CHAT_PINS + " pinned chats");
      }
      change.pin = msg.pin ? has || Date.now() : 0;
    }
    if (msg.mute !== undefined) {
      const until = Number(msg.mute);
      if (!Number.isSafeInteger(until) || until < -1) refuse("bad_request", "Muted until when?");
      change.mute = until;
    }
    if (typeof msg.archived === "boolean") {
      change.archived = msg.archived ? 1 : 0;
      if (msg.archived) change.pin = 0;
    }
    if (typeof msg.unread === "boolean") change.unread = msg.unread ? 1 : 0;
    this.setPrefs(chat, me.id, change);
  }

  // A new message brings a chat back from the archive, unless it is muted.
  wakeChat(chat, from) {
    const now = Date.now();
    for (const r of this.sql.exec("SELECT uid, mute FROM prefs WHERE chat = ? AND archived = 1 AND uid != ?", chat, from).toArray()) {
      if (r.mute !== -1 && r.mute <= now) this.setPrefs(chat, r.uid, { archived: 0 });
    }
  }

  // {chat, text, tag}: tag is the client's own, so that it knows its own words when they come back.
  onDraft(ws, me, msg) {
    const chat = String(msg.chat ?? "");
    this.member(chat, me.id);
    this.limit(me.id + ":draft", 40);
    const text = String(msg.text ?? "").slice(0, TEXT_MAX);
    const kept = text.trim() ? text : "";
    if (this.prefRow(chat, me.id).draft === kept) return;
    const at = Date.now();
    this.sql.exec(`INSERT INTO prefs (uid, chat, draft, draft_at) VALUES (?, ?, ?, ?)
                   ON CONFLICT (uid, chat) DO UPDATE SET draft = excluded.draft, draft_at = excluded.draft_at`,
      me.id, chat, kept, at);
    // Only the newest is worth catching up with.
    this.sql.exec("DELETE FROM events WHERE uid = ? AND kind = 'draft' AND json_extract(payload, '$.chat_id') = ?", me.id, chat);
    this.emit({ uid: me.id, kind: "draft", payload: { chat_id: chat, draft: { text: kept, at }, tag: String(msg.tag ?? "").slice(0, 64) } });
  }

  foldersOf(uid) {
    const row = this.sql.exec("SELECT list FROM folders WHERE uid = ?", uid).toArray()[0];
    return row ? JSON.parse(row.list) : [];
  }

  // {list: [{id, name, chats}]}: all of them, in their order.
  onFolders(ws, me, msg) {
    this.limit(me.id + ":folders", 30);
    if (!Array.isArray(msg.list)) refuse("bad_request", "No folders");
    if (msg.list.length > FOLDERS_MAX) refuse("too_many", "At most " + FOLDERS_MAX + " folders");
    const mine = new Set(this.sql.exec("SELECT chat FROM members WHERE uid = ?", me.id).toArray().map((r) => r.chat));
    const seen = new Set();
    const list = msg.list.map((f) => {
      const name = clean(f?.name, FOLDER_NAME);
      if (!name) refuse("bad_name", "Name the folder");
      let id = String(f.id ?? "");
      if (!/^[0-9a-zA-Z_-]{1,32}$/.test(id) || seen.has(id)) id = randomHex(6);
      seen.add(id);
      const chats = [...new Set((Array.isArray(f.chats) ? f.chats : []).map(String))].filter((c) => mine.has(c)).slice(0, FOLDER_CHATS);
      return { id, name, chats };
    });
    this.sql.exec("INSERT INTO folders (uid, list) VALUES (?, ?) ON CONFLICT (uid) DO UPDATE SET list = excluded.list", me.id, JSON.stringify(list));
    this.emit({ uid: me.id, kind: "folders", payload: { folders: list } });
  }

  chats({ me }) {
    const ids = this.sql.exec("SELECT chat FROM members WHERE uid = ?", me.id).toArray().map((r) => r.chat);
    const seq = this.sql.exec("SELECT COALESCE(MAX(seq), 0) AS s FROM events").one().s;
    return json({ seq, chats: ids.map((id) => this.view(id, me.id)), folders: this.foldersOf(me.id) });
  }

  addMember(chat, uid) {
    this.sql.exec("INSERT OR IGNORE INTO members (chat, uid, joined) VALUES (?, ?, ?)", chat, uid, Date.now());
  }

  async createChat({ request, me }) {
    const b = await this.body(request);
    if (b.kind === "saved") {
      const id = SAVED + me.id;
      if (!this.sql.exec("SELECT 1 FROM chats WHERE id = ?", id).toArray().length) {
        this.sql.exec("INSERT INTO chats (id, kind, name, created) VALUES (?, 'dm', 'Избранное', ?)", id, Date.now());
        this.addMember(id, me.id);
        this.emit({ chat: id, kind: "chat", payload: { chat: this.shared(id) } });
      }
      return json(this.view(id, me.id));
    }
    if (b.kind === "dm") {
      const other = this.userById(String(b.with ?? ""));
      if (other.id === me.id) refuse("self", "That is you");
      const id = "dm_" + [me.id, other.id].sort().join("_");
      if (!this.sql.exec("SELECT 1 FROM chats WHERE id = ?", id).toArray().length) {
        this.sql.exec("INSERT INTO chats (id, kind, created) VALUES (?, 'dm', ?)", id, Date.now());
        this.addMember(id, me.id);
        this.addMember(id, other.id);
        this.emit({ chat: id, kind: "chat", payload: { chat: this.shared(id) } });
      }
      return json(this.view(id, me.id));
    }
    if (b.kind !== "group") refuse("bad_request", "A chat is a dm or a group");
    const name = clean(b.name, GROUP_NAME_MAX);
    if (!name) refuse("bad_name", "Name the group");
    const others = [...new Set((b.members || []).map(String))].filter((id) => id !== me.id);
    if (others.length + 1 > GROUP_MAX) refuse("too_big", "A group holds at most " + GROUP_MAX + " people", 413);
    for (const id of others) this.userById(id);
    const id = "g_" + randomHex(8);
    this.sql.exec("INSERT INTO chats (id, kind, name, admin, created) VALUES (?, 'group', ?, ?, ?)", id, name, me.id, Date.now());
    this.addMember(id, me.id);
    for (const uid of others) this.addMember(id, uid);
    this.emit({ chat: id, kind: "chat", payload: { chat: this.shared(id) } });
    return json(this.view(id, me.id));
  }

  rightsOf(row) { return { ...RIGHTS, ...(row.rights ? JSON.parse(row.rights) : {}) }; }

  leads(row, uid) {
    return row.admin === uid || this.sql.exec("SELECT 1 FROM members WHERE chat = ? AND uid = ? AND role = 'admin'", row.id, uid).toArray().length > 0;
  }

  // May this member do that (write, add, pin, info) here? Not in a group: always.
  can(row, uid, what) { return row.kind !== "group" || this.rightsOf(row)[what] || this.leads(row, uid); }

  // The group, if this person may do that in it; what "lead": is its owner or an admin.
  groupFor(chatId, me, what) {
    const row = this.chatRow(chatId);
    this.member(chatId, me.id);
    if (row.kind !== "group") refuse("not_group", "Only a group has that");
    if (what === "lead" ? !this.leads(row, me.id) : !this.can(row, me.id, what)) {
      refuse("not_admin", "Only the group's admins can do that", 403);
    }
    return row;
  }

  async patchChat({ request, me, params }) {
    // {name?, about?, rights?: {write, add, pin, info}, admin?: the new owner}: what is named changes.
    const b = await this.body(request);
    const row = this.groupFor(params[0], me, b.rights !== undefined || b.admin !== undefined ? "lead" : "info");
    const change = {};
    if (b.name !== undefined || (b.about === undefined && b.rights === undefined && b.admin === undefined)) {
      change.name = clean(b.name, GROUP_NAME_MAX);
      if (!change.name) refuse("bad_name", "Name the group");
    }
    if (b.about !== undefined) change.about = clean(b.about, ABOUT_MAX);
    if (b.rights !== undefined) {
      const rights = this.rightsOf(row);
      for (const key of Object.keys(RIGHTS)) if (typeof b.rights?.[key] === "boolean") rights[key] = b.rights[key];
      change.rights = JSON.stringify(rights);
    }
    if (b.admin !== undefined) {
      if (row.admin !== me.id) refuse("not_admin", "Only the group's owner can give it away", 403);
      change.admin = String(b.admin);
      this.member(row.id, change.admin);
    }
    for (const [key, value] of Object.entries(change)) this.sql.exec(`UPDATE chats SET ${key} = ? WHERE id = ?`, value, row.id);
    // Who gave the group away stays an admin; the owner needs no role.
    if (change.admin) this.sql.exec("UPDATE members SET role = CASE WHEN uid = ? THEN '' WHEN uid = ? THEN 'admin' ELSE role END WHERE chat = ?", change.admin, me.id, row.id);
    this.emit({ chat: params[0], kind: "chat", payload: { chat: this.shared(params[0]) } });
    return json(this.view(params[0], me.id));
  }

  // {user, on}: the owner makes an admin, or takes it back.
  async putAdmin({ request, me, params }) {
    const row = this.groupFor(params[0], me, "lead");
    if (row.admin !== me.id) refuse("not_admin", "Only the group's owner names its admins", 403);
    const b = await this.body(request);
    const uid = String(b.user ?? "");
    this.member(row.id, uid);
    if (uid !== me.id) this.sql.exec("UPDATE members SET role = ? WHERE chat = ? AND uid = ?", b.on === false ? "" : "admin", row.id, uid);
    this.emit({ chat: row.id, kind: "chat", payload: { chat: this.shared(row.id) } });
    return json(this.view(row.id, me.id));
  }

  // The group's invitation: a code that lets anybody in. GET makes one if there is none, POST a new one instead.
  invite({ request, me, params }) {
    const row = this.groupFor(params[0], me, "add");
    let code = row.invite;
    if (!code || request.method === "POST") {
      code = randomHex(12);
      this.sql.exec("UPDATE chats SET invite = ? WHERE id = ?", code, row.id);
    }
    return json({ code });
  }

  invited(code) {
    const row = INVITE.test(code) ? this.sql.exec("SELECT * FROM chats WHERE invite = ?", code).toArray()[0] : null;
    if (!row) refuse("no_invite", "This invitation is no longer valid", 404);
    return row;
  }

  inviteGet({ me, params }) {
    this.limit(me.id + ":invite", 15);
    const row = this.invited(params[0]);
    const ids = this.memberIds(row.id);
    return json({ chat: row.id, name: row.name, about: row.about, avatar_v: row.avatar_v, people: ids.length, member: ids.includes(me.id) });
  }

  join({ me, params }) {
    this.limit(me.id + ":invite", 15);
    const row = this.invited(params[0]);
    this.letIn(row.id, me);
    return json(this.view(row.id, me.id));
  }

  letIn(chat, user) {
    const ids = this.memberIds(chat);
    if (ids.includes(user.id)) return;
    if (ids.length >= GROUP_MAX) refuse("too_big", "A group holds at most " + GROUP_MAX + " people", 413);
    this.addMember(chat, user.id);
    // What was said before them is not unread.
    this.sql.exec("UPDATE members SET read_upto = (SELECT last_seq FROM chats WHERE id = ?) WHERE chat = ? AND uid = ?", chat, chat, user.id);
    this.emit({ chat, kind: "member_added", payload: { chat_id: chat, user: this.withPresence(user) } });
    this.emit({ chat, kind: "chat", payload: { chat: this.shared(chat) } });
  }

  // Who has read a message, and when as far as it is known: [{user, at}], the first to read first.
  readers({ me, params }) {
    const [chat, id] = params;
    this.member(chat, me.id);
    const row = this.sql.exec(`SELECT * FROM messages WHERE chat = ? AND id = ? AND deleted = 0 AND ${VISIBLE}`, chat, id, me.id).toArray()[0];
    if (!row) refuse("no_message", "No such message", 404);
    const list = this.sql.exec(
      `SELECT uid, (SELECT MIN(at) FROM reads r WHERE r.chat = m.chat AND r.uid = m.uid AND r.upto >= ?) AS at
       FROM members m WHERE chat = ? AND read_upto >= ? AND uid != ? AND joined <= ? ORDER BY at IS NULL, at`,
      row.seq, chat, row.seq, row.from_id, row.at).toArray();
    return json({ readers: list.map((r) => ({ user: r.uid, at: r.at })) });
  }

  // Read up to there: who and when.
  readTo(chat, uid, upto) {
    this.sql.exec("UPDATE members SET read_upto = ? WHERE chat = ? AND uid = ?", upto, chat, uid);
    this.sql.exec("INSERT OR IGNORE INTO reads (chat, uid, upto, at) VALUES (?, ?, ?, ?)", chat, uid, upto, Date.now());
  }

  async putChatAvatar({ request, me, params }) {
    this.groupFor(params[0], me, "info");
    const { bytes, type } = await this.picture(request);
    this.sql.exec("UPDATE chats SET avatar = ?, avatar_type = ?, avatar_v = avatar_v + 1 WHERE id = ?", bytes, type, params[0]);
    this.emit({ chat: params[0], kind: "chat", payload: { chat: this.shared(params[0]) } });
    return json(this.view(params[0], me.id));
  }

  chatAvatar({ me, params }) {
    this.member(params[0], me.id);
    const row = this.chatRow(params[0]);
    return this.servePicture(row.avatar, row.avatar_type);
  }

  async postMember({ request, me, params }) {
    const chat = params[0];
    this.groupFor(chat, me, "add");
    this.letIn(chat, this.userById(String((await this.body(request)).user ?? "")));
    return json(this.view(chat, me.id));
  }

  leave(chat, uid) {
    const row = this.chatRow(chat);
    let admin = row.admin;
    if (admin === uid) {
      const next = this.sql.exec("SELECT uid FROM members WHERE chat = ? AND uid != ? ORDER BY role DESC, joined LIMIT 1", chat, uid).toArray()[0];
      admin = next ? next.uid : null;
      this.sql.exec("UPDATE chats SET admin = ? WHERE id = ?", admin, chat);
    }
    this.leaveChatCalls(chat, uid);
    this.emit({ chat, kind: "member_removed", payload: { chat_id: chat, user_id: uid, admin } });
    this.sql.exec("DELETE FROM members WHERE chat = ? AND uid = ?", chat, uid);
    this.sql.exec("DELETE FROM prefs WHERE chat = ? AND uid = ?", chat, uid);
    if (!this.memberIds(chat).length) {
      this.sql.exec("DELETE FROM messages WHERE chat = ?", chat);
      this.sql.exec("DELETE FROM reactions WHERE chat = ?", chat);
      this.sql.exec("DELETE FROM pins WHERE chat = ?", chat);
      this.sql.exec("DELETE FROM hidden WHERE chat = ?", chat);
      this.sql.exec("DELETE FROM reads WHERE chat = ?", chat);
      this.sql.exec("DELETE FROM chats WHERE id = ?", chat);
    }
  }

  deleteMember({ me, params }) {
    const [chat, uid] = params;
    const row = this.chatRow(chat);
    this.member(chat, me.id);
    if (row.kind !== "group") refuse("not_group", "A dm cannot be left");
    // An admin removes members; another admin only the owner.
    if (uid !== me.id && row.admin !== me.id && !(this.leads(row, me.id) && !this.leads(row, uid))) {
      refuse("not_admin", "Only the group's admins can do that", 403);
    }
    this.member(chat, uid);
    this.leave(chat, uid);
    return json({ ok: true });
  }

  history({ url, me, params }) {
    this.member(params[0], me.id);
    const before = Number(url.searchParams.get("before")) || Number.MAX_SAFE_INTEGER;
    // since: down to this one, many at once - to a message found far back.
    const since = Number(url.searchParams.get("since")) || 0;
    const limit = Math.max(1, Math.min(since ? 1000 : 100, Number(url.searchParams.get("limit")) || 50));
    const rows = this.sql.exec(`SELECT * FROM messages WHERE chat = ? AND seq < ? AND seq >= ? AND ${VISIBLE} ORDER BY seq DESC LIMIT ?`,
      params[0], before, since, me.id, limit).toArray();
    const reactions = this.reactionsOf(rows.map((r) => r.id));
    return json({ messages: rows.reverse().map((r) => this.messageView(r, reactions)) });
  }

  // ?q=words[&chat=][&from=who wrote][&before=at of the last one got]: every word begins a word of the
  // message or of its file's name; the newest first. {messages, total, more}
  search({ url, me }) {
    this.limit(me.id + ":search", 30);
    const q = url.searchParams;
    const words = String(q.get("q") ?? "").slice(0, 200).replace(/ё/g, "е").replace(/Ё/g, "Е").match(/[\p{L}\p{N}\p{M}]+/gu) || [];
    if (!words.length) return json({ messages: [], total: 0, more: false });
    const chat = q.get("chat"), from = q.get("from"), before = Number(q.get("before")) || 0;
    if (chat) this.member(chat, me.id);
    let where = `FROM words w JOIN messages m ON m.rowid = w.rowid JOIN members mine ON mine.chat = m.chat AND mine.uid = ?
                 WHERE words MATCH ? AND m.deleted = 0 AND m.id NOT IN (SELECT msg FROM hidden WHERE uid = ?)`;
    const args = [me.id, words.slice(0, 12).map((w) => '"' + w + '"*').join(" "), me.id];
    if (chat) { where += " AND m.chat = ?"; args.push(chat); }
    if (from) { where += " AND m.from_id = ?"; args.push(from); }
    const total = this.sql.exec("SELECT COUNT(*) AS n " + where, ...args).one().n;
    if (before) { where += " AND m.at < ?"; args.push(before); }
    const rows = this.sql.exec(`SELECT m.* ${where} ORDER BY m.at DESC, m.seq DESC LIMIT ?`, ...args, FOUND_PAGE + 1).toArray();
    const more = rows.length > FOUND_PAGE;
    if (more) rows.pop();
    const reactions = this.reactionsOf(rows.map((r) => r.id));
    return json({ messages: rows.map((r) => this.messageView(r, reactions)), total, more });
  }

  // ---------------------------------------------------------------- the live connection
  connect({ request, me }) {
    if ((request.headers.get("upgrade") || "").toLowerCase() !== "websocket") refuse("bad_request", "This address is a WebSocket");
    const pair = new WebSocketPair();
    const [client, server] = Object.values(pair);
    const wasOnline = this.ctx.getWebSockets(me.id).length > 0;
    this.ctx.acceptWebSocket(server, [me.id]);
    server.serializeAttachment({ uid: me.id });
    // Back within GONE_MS: still in those calls. Their views go out again, so a client that lost
    // its call window (Maya restarted) learns it is still in one and can leave it.
    const back = this.sql.exec(`SELECT call FROM call_members WHERE uid = ? AND left_at IS NULL AND gone_at IS NOT NULL
       AND call IN (SELECT id FROM calls WHERE state != 'ended')`, me.id).toArray();
    this.sql.exec("UPDATE call_members SET gone_at = NULL WHERE uid = ? AND left_at IS NULL", me.id);
    if (!wasOnline) this.announce(me.id, true);
    for (const r of back) this.emitCall(r.call);
    return new Response(null, { status: 101, webSocket: client });
  }

  announce(uid, online) {
    const row = this.userById(uid);
    // Everybody online hears it: the People list shows the whole studio, not only friends.
    this.deliver({ kind: "presence", user_id: uid, online, last_seen: row.last_seen }, null);
  }

  async webSocketMessage(ws, raw) {
    const { uid } = ws.deserializeAttachment() || {};
    let msg = {};
    try {
      msg = JSON.parse(typeof raw === "string" ? raw : new TextDecoder().decode(raw));
      const me = this.userById(uid);
      const handler = { hello: this.onHello, send: this.onSend, edit: this.onEdit, delete: this.onDelete,
                        read: this.onRead, typing: this.onTyping, react: this.onReact,
                        forward: this.onForward, pin: this.onPin, hide: this.onHide,
                        prefs: this.onPrefs, draft: this.onDraft, folders: this.onFolders,
                        call_start: this.onCallStart, call_join: this.onCallJoin, call_leave: this.onCallLeave,
                        call_decline: this.onCallDecline, call_signal: this.onCallSignal }[msg.type];
      if (!handler) refuse("bad_request", "Unknown message " + msg.type);
      await handler.call(this, ws, me, msg);
    } catch (e) {
      const code = e instanceof Refusal ? e.code : "server";
      const text = e instanceof Refusal ? e.message : "The server failed: " + e.message;
      try { ws.send(JSON.stringify({ kind: "error", cid: msg.cid ?? null, code, text })); } catch { /* gone */ }
    }
  }

  async webSocketClose(ws) {
    const { uid } = ws.deserializeAttachment() || {};
    try { ws.close(1000, "bye"); } catch { /* already closed */ }
    if (!uid) return;
    const others = this.ctx.getWebSockets(uid).filter((s) => s !== ws && s.readyState === WebSocket.OPEN);
    if (!others.length && this.sql.exec("SELECT 1 FROM users WHERE id = ?", uid).toArray().length) {
      this.sql.exec("UPDATE users SET last_seen = ? WHERE id = ?", Date.now(), uid);
      this.announce(uid, false);
      // Gone from every socket: out of any call in GONE_MS unless they come back.
      const now = Date.now();
      const marked = this.sql.exec(`UPDATE call_members SET gone_at = ? WHERE uid = ? AND left_at IS NULL AND gone_at IS NULL
         AND call IN (SELECT id FROM calls WHERE state != 'ended') RETURNING call`, now, uid).toArray();
      if (marked.length) await this.wake(now + GONE_MS);
    }
  }

  async webSocketError(ws) { await this.webSocketClose(ws); }

  onHello(ws, me, msg) {
    const since = Number(msg.since) || 0;
    const oldest = this.sql.exec("SELECT MIN(seq) AS s FROM events").one().s;
    const newest = this.sql.exec("SELECT COALESCE(MAX(seq), 0) AS s FROM events").one().s;
    if (since <= 0 || (oldest != null && since < oldest - 1)) {
      ws.send(JSON.stringify({ kind: "resync" }));
    } else {
      let after = since;
      for (;;) {
        const rows = this.sql.exec(
          `SELECT * FROM events WHERE seq > ? AND (uid = ? OR (uid IS NULL AND chat IS NULL)
             OR chat IN (SELECT chat FROM members WHERE uid = ?)) ORDER BY seq LIMIT 500`, after, me.id, me.id).toArray();
        for (const r of rows) ws.send(JSON.stringify({ seq: r.seq, kind: r.kind, ...JSON.parse(r.payload) }));
        if (rows.length < 500) break;
        after = rows[rows.length - 1].seq;
      }
    }
    ws.send(JSON.stringify({ kind: "caught_up", seq: newest }));
  }

  writable(chat, me) {
    const row = this.chatRow(chat);
    this.member(chat, me.id);
    if (row.kind === "dm" && !chat.startsWith(SAVED) && !this.memberIds(chat).some((id) => id !== me.id)) {
      refuse("no_user", "The other person has left", 403);
    }
    if (!this.can(row, me.id, "write")) refuse("no_right", "Only the admins write in this group", 403);
    return row;
  }

  // A file's caption: may be empty.
  caption(raw) {
    const text = String(raw ?? "").replace(/^\s+|\s+$/gu, "");
    if (text.length > TEXT_MAX) refuse("too_long", "A message is at most " + TEXT_MAX + " characters");
    return text;
  }

  text(raw) {
    const text = String(raw ?? "").replace(/^\s+|\s+$/gu, "");
    if (!text) refuse("empty", "An empty message");
    if (text.length > TEXT_MAX) refuse("too_long", "A message is at most " + TEXT_MAX + " characters");
    return text;
  }

  onSend(ws, me, msg) {
    const cid = String(msg.cid ?? "");
    if (!cid || cid.length > 64) refuse("bad_request", "A message needs its cid");
    const chat = String(msg.chat ?? "");
    const known = this.sql.exec("SELECT * FROM messages WHERE from_id = ? AND cid = ?", me.id, cid).toArray()[0];
    if (known) { ws.send(JSON.stringify({ kind: "ack", cid, id: known.id, seq: known.seq })); return; }
    this.limit(me.id + ":msg", 20);
    this.writable(chat, me);
    const fileId = msg.file ? String(msg.file) : null;
    let album = null;
    if (fileId) {
      const f = this.sql.exec("SELECT * FROM files WHERE id = ?", fileId).toArray()[0];
      if (!f || f.uid !== me.id || f.chat !== chat) refuse("no_file", "No such file", 404);
      if (f.state !== "ready") refuse("not_ready", "The file has not finished uploading", 409);
      if (ALBUM.test(String(msg.album ?? "")) && ALBUM_KINDS.has(f.kind)) {
        // One person's, in one chat, at most ten: what is over stands by itself.
        const has = this.sql.exec("SELECT from_id FROM messages WHERE chat = ? AND album = ?", chat, msg.album).toArray();
        if (has.length < ALBUM_MOST && has.every((r) => r.from_id === me.id)) album = msg.album;
      }
    }
    const text = fileId ? this.caption(msg.text) : this.text(msg.text);
    let reply = msg.reply_to ? String(msg.reply_to) : null;
    const of = reply ? this.sql.exec("SELECT text FROM messages WHERE chat = ? AND id = ?", chat, reply).toArray()[0] : null;
    if (!of) reply = null;
    const part = of ? clean(msg.quote, QUOTE_MAX) : "";
    // The part is chosen in the text as it is shown: without the marks of bold, code and the rest.
    const bare = (t) => t.replace(/```|`|\*\*|__|~~|\|\|/g, "");
    const quote = part && bare(of.text).includes(bare(part)) ? part : null;
    const spot = spotOf(msg.spot);
    const message = this.ctx.storage.transactionSync(() => {
      const seq = this.sql.exec("UPDATE chats SET last_seq = last_seq + 1 WHERE id = ? RETURNING last_seq", chat).one().last_seq;
      const id = randomHex(8);
      const at = Date.now();
      this.sql.exec("INSERT INTO messages (chat, seq, id, from_id, cid, text, reply_to, at, file, quote, album, spot) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
        chat, seq, id, me.id, cid, text, reply, at, fileId, quote, album, spot);
      if (fileId) this.sql.exec("UPDATE files SET state = 'attached', msg = ?, at = ? WHERE id = ?", id, at, fileId);
      this.readTo(chat, me.id, seq);
      return this.messageView(this.sql.exec("SELECT * FROM messages WHERE id = ?", id).one());
    });
    this.emit({ chat, kind: "message", payload: { message } });
    this.wakeChat(chat, message.from_id);
    ws.send(JSON.stringify({ kind: "ack", cid, id: message.id, seq: message.seq }));
  }

  ids(raw) {
    const ids = [...new Set((Array.isArray(raw) ? raw : []).map(String))];
    if (!ids.length) refuse("bad_request", "No messages");
    if (ids.length > AT_ONCE) refuse("too_many", "At most " + AT_ONCE + " messages at once");
    return ids;
  }

  // These messages of a chat as this person sees them, oldest first.
  seen(chat, ids, uid) {
    return ids.map((id) => this.sql.exec(`SELECT * FROM messages WHERE chat = ? AND id = ? AND deleted = 0 AND ${VISIBLE}`,
      chat, id, uid).toArray()[0]).filter(Boolean).sort((a, b) => a.seq - b.seq);
  }

  // {chat: to, from: the chat they are in, ids, cid}: each becomes a message of mine that names its author.
  onForward(ws, me, msg) {
    const cid = String(msg.cid ?? "");
    if (!cid || cid.length > 60) refuse("bad_request", "A message needs its cid");
    const chat = String(msg.chat ?? "");
    const from = String(msg.from ?? "");
    const known = this.sql.exec("SELECT id, seq FROM messages WHERE from_id = ? AND cid = ?", me.id, cid + ":0").toArray()[0];
    if (known) { ws.send(JSON.stringify({ kind: "ack", cid, id: known.id, seq: known.seq })); return; }
    this.limit(me.id + ":forward", 10);
    this.member(from, me.id);
    this.writable(chat, me);
    const rows = this.seen(from, this.ids(msg.ids), me.id).filter((r) => !r.call);
    if (!rows.length) refuse("no_message", "No such message", 404);
    const albums = new Map();       // an album goes on as an album, under a mark of its own
    const albumOf = (r) => { if (!r.album) return null; if (!albums.has(r.album)) albums.set(r.album, randomHex(8)); return albums.get(r.album); };
    const messages = this.ctx.storage.transactionSync(() => rows.map((r, i) => {
      const seq = this.sql.exec("UPDATE chats SET last_seq = last_seq + 1 WHERE id = ? RETURNING last_seq", chat).one().last_seq;
      const id = randomHex(8);
      const at = Date.now();
      const file = r.file && this.sql.exec("SELECT 1 FROM files WHERE id = ?", r.file).toArray().length ? randomHex(8) : null;
      if (file) {
        this.sql.exec(`INSERT INTO files (id, chat, uid, name, kind, bytes, zip, fps, range, state, msg, at,
                                          thumb, thumb_type, thumb_v, sheet, media, object)
                       SELECT ?, ?, ?, name, kind, bytes, zip, fps, range, state, ?, ?,
                              thumb, thumb_type, thumb_v, sheet, media, COALESCE(object, id) FROM files WHERE id = ?`,
          file, chat, me.id, id, at, r.file);
      }
      const author = r.fwd || JSON.stringify({ id: r.from_id, name: this.shownName(r.from_id) });
      this.sql.exec("INSERT INTO messages (chat, seq, id, from_id, cid, text, reply_to, at, file, fwd, album, spot) VALUES (?, ?, ?, ?, ?, ?, NULL, ?, ?, ?, ?, ?)",
        chat, seq, id, me.id, cid + ":" + i, r.text, at, file, author, file ? albumOf(r) : null, r.spot ?? null);
      this.readTo(chat, me.id, seq);
      return this.messageView(this.sql.exec("SELECT * FROM messages WHERE id = ?", id).one());
    }));
    for (const message of messages) this.emit({ chat, kind: "message", payload: { message } });
    this.wakeChat(chat, me.id);
    ws.send(JSON.stringify({ kind: "ack", cid, id: messages[0].id, seq: messages[0].seq }));
  }

  shownName(uid) {
    const u = this.sql.exec("SELECT name, nick FROM users WHERE id = ?", uid).toArray()[0];
    return u ? u.name || "@" + u.nick : "";
  }

  // Who may pins for everybody in the chat.
  onPin(ws, me, msg) {
    const chat = String(msg.chat ?? "");
    this.member(chat, me.id);
    if (!this.can(this.chatRow(chat), me.id, "pin")) refuse("no_right", "Only the admins pin in this group", 403);
    this.limit(me.id + ":pin", 20);
    const row = this.seen(chat, [String(msg.id ?? "")], me.id)[0];
    if (!row || row.call) refuse("no_message", "No such message", 404);
    const on = msg.on !== false;
    const had = this.sql.exec("SELECT 1 FROM pins WHERE chat = ? AND msg = ?", chat, row.id).toArray().length > 0;
    if (on === had) return;
    if (on) {
      const n = this.sql.exec("SELECT COUNT(*) AS n FROM pins WHERE chat = ?", chat).one().n;
      if (n >= PINS_MAX) refuse("too_many", "At most " + PINS_MAX + " pinned messages in a chat");
      this.sql.exec("INSERT INTO pins (chat, msg, by, at) VALUES (?, ?, ?, ?)", chat, row.id, me.id, Date.now());
    } else {
      this.sql.exec("DELETE FROM pins WHERE chat = ? AND msg = ?", chat, row.id);
    }
    this.emit({ chat, kind: "pinned", payload: { chat_id: chat, id: row.id, user_id: me.id, on,
                                                message: on ? this.messageView(row) : null } });
  }

  // Deleted for me only: my other clients hear it, nobody else does.
  onHide(ws, me, msg) {
    const chat = String(msg.chat ?? "");
    this.member(chat, me.id);
    this.limit(me.id + ":hide", 20);
    const ids = this.seen(chat, this.ids(msg.ids), me.id).map((r) => r.id);
    if (!ids.length) return;
    for (const id of ids) this.sql.exec("INSERT OR IGNORE INTO hidden (uid, msg, chat) VALUES (?, ?, ?)", me.id, id, chat);
    const { last, unread, mentions } = this.tail(chat, me.id);
    this.emit({ uid: me.id, kind: "hidden", payload: { chat_id: chat, ids, last, unread, mentions } });
  }

  // led: an admin of the group may do it with anybody's.
  own(chat, id, me, led = false) {
    this.member(chat, me.id);
    const row = this.sql.exec("SELECT * FROM messages WHERE chat = ? AND id = ?", chat, String(id ?? "")).toArray()[0];
    if (!row || row.deleted) refuse("no_message", "No such message", 404);
    if (row.from_id !== me.id && !(led && this.leads(this.chatRow(chat), me.id))) refuse("not_yours", "Only your own messages", 403);
    return row;
  }

  onEdit(ws, me, msg) {
    const chat = String(msg.chat ?? "");
    const row = this.own(chat, msg.id, me);
    if (row.call) refuse("bad_request", "A call's line cannot be edited");
    if (row.fwd) refuse("bad_request", "A forwarded message cannot be edited");
    const text = row.file ? this.caption(msg.text) : this.text(msg.text);
    const at = Date.now();
    this.sql.exec("UPDATE messages SET text = ?, edited_at = ? WHERE id = ?", text, at, row.id);
    this.emit({ chat, kind: "edited", payload: { chat_id: chat, id: row.id, text, edited_at: at } });
  }

  async onDelete(ws, me, msg) {
    const chat = String(msg.chat ?? "");
    const row = this.own(chat, msg.id, me, true);
    this.sql.exec("UPDATE messages SET deleted = 1, text = '' WHERE id = ?", row.id);
    this.sql.exec("DELETE FROM reactions WHERE msg = ?", row.id);
    this.sql.exec("DELETE FROM pins WHERE chat = ? AND msg = ?", chat, row.id);
    this.emit({ chat, kind: "deleted", payload: { chat_id: chat, id: row.id } });
    const file = row.file ? this.sql.exec("SELECT * FROM files WHERE id = ?", row.file).toArray()[0] : null;
    if (file) await this.dropFile(file);
  }

  onRead(ws, me, msg) {
    const chat = String(msg.chat ?? "");
    const mine = this.member(chat, me.id);
    this.setPrefs(chat, me.id, { unread: 0 });
    const last = this.chatRow(chat).last_seq;
    const upto = Math.min(Number(msg.upto) || 0, last);
    if (upto <= mine.read_upto) return;
    this.readTo(chat, me.id, upto);
    this.emit({ chat, kind: "read", payload: { chat_id: chat, user_id: me.id, upto } });
  }

  onReact(ws, me, msg) {
    const chat = String(msg.chat ?? "");
    this.member(chat, me.id);
    const id = String(msg.id ?? "");
    const row = this.sql.exec("SELECT * FROM messages WHERE chat = ? AND id = ?", chat, id).toArray()[0];
    if (!row || row.deleted) refuse("no_message", "No such message", 404);
    const emoji = String(msg.emoji ?? "");
    if (!EMOJI.test(emoji)) refuse("bad_emoji", "A reaction is one emoji");
    const on = msg.on !== false;
    const had = this.sql.exec("SELECT 1 FROM reactions WHERE msg = ? AND uid = ? AND emoji = ?", id, me.id, emoji)
      .toArray().length > 0;
    if (on === had) return;
    this.limit(me.id + ":react", 30);
    if (on) {
      const n = this.sql.exec("SELECT COUNT(*) AS n FROM reactions WHERE msg = ? AND uid = ?", id, me.id).one().n;
      if (n >= REACTIONS_EACH) refuse("too_many", "At most " + REACTIONS_EACH + " reactions on one message");
      this.sql.exec("INSERT INTO reactions (chat, msg, uid, emoji, at) VALUES (?, ?, ?, ?, ?)",
        chat, id, me.id, emoji, Date.now());
    } else {
      this.sql.exec("DELETE FROM reactions WHERE msg = ? AND uid = ? AND emoji = ?", id, me.id, emoji);
    }
    this.emit({ chat, kind: "reaction", payload: { chat_id: chat, id, user_id: me.id, emoji, on } });
  }

  // ---------------------------------------------------------------- calls
  callView(id) {
    const c = this.sql.exec("SELECT * FROM calls WHERE id = ?", id).toArray()[0];
    if (!c) return null;
    const rows = this.sql.exec("SELECT uid, left_at, declined FROM call_members WHERE call = ? ORDER BY joined_at", id).toArray();
    return { id: c.id, chat: c.chat, by: c.by, kind: c.kind, cid: c.cid, state: c.state,
             members: rows.filter((r) => r.left_at == null && !r.declined).map((r) => r.uid),
             declined: rows.filter((r) => r.declined).map((r) => r.uid),
             started_at: c.started_at, answered_at: c.answered_at ?? null, ended_at: c.ended_at ?? null };
  }

  emitCall(id) {
    const view = this.callView(id);
    if (view) this.emit({ chat: view.chat, kind: "call", payload: { call: view } });
  }

  liveCall(id) {
    const c = this.sql.exec("SELECT * FROM calls WHERE id = ?", id).toArray()[0];
    if (!c || c.state === "ended") refuse("no_call", "This call has ended", 404);
    return c;
  }

  async onCallStart(ws, me, msg) {
    this.limit(me.id + ":call", 10);
    const chat = String(msg.chat ?? "");
    const kind = msg.kind === "video" || msg.kind === "audio" ? msg.kind : refuse("bad_request", "A call is audio or video");
    const cid = String(msg.cid ?? "").slice(0, 64);
    this.writable(chat, me);
    if (chat.startsWith(SAVED)) refuse("self", "That is you");
    if (this.sql.exec("SELECT 1 FROM calls WHERE chat = ? AND state != 'ended'", chat).toArray().length) {
      refuse("call_exists", "This chat already has a call - join it");
    }
    // Arm the timer first: a call that rings with no alarm behind it would block the chat for good.
    await this.wake(Date.now() + RING_MS);
    if (this.sql.exec("SELECT 1 FROM calls WHERE chat = ? AND state != 'ended'", chat).toArray().length) {
      refuse("call_exists", "This chat already has a call - join it");
    }
    const id = randomHex(8);
    const now = Date.now();
    this.sql.exec("INSERT INTO calls (id, chat, by, kind, cid, state, started_at) VALUES (?, ?, ?, ?, ?, 'ringing', ?)",
      id, chat, me.id, kind, cid, now);
    this.sql.exec("INSERT INTO call_members (call, uid, joined_at) VALUES (?, ?, ?)", id, me.id, now);
    this.emitCall(id);
  }

  // A person who is no longer in the chat (removed, or the account deleted) leaves its running calls.
  leaveChatCalls(chat, uid) {
    for (const c of this.sql.exec("SELECT id FROM calls WHERE chat = ? AND state != 'ended'", chat).toArray()) {
      if (this.callView(c.id).members.includes(uid)) this.leaveCall(c.id, uid);
    }
  }

  inChat(chat, uid) {
    return this.sql.exec("SELECT 1 FROM members WHERE chat = ? AND uid = ?", chat, uid).toArray().length > 0;
  }

  onCallJoin(ws, me, msg) {
    this.limit(me.id + ":call", 10);
    const c = this.liveCall(String(msg.call ?? ""));
    this.member(c.chat, me.id);
    const view = this.callView(c.id);
    // Already in it (a second join, or a client that lost its window): the view again, so it knows.
    if (view.members.includes(me.id)) { this.emitCall(c.id); return; }
    if (view.members.length >= CALL_MAX) refuse("call_full", "A call holds at most " + CALL_MAX + " people");
    const now = Date.now();
    this.sql.exec(`INSERT INTO call_members (call, uid, joined_at) VALUES (?, ?, ?)
       ON CONFLICT (call, uid) DO UPDATE SET joined_at = excluded.joined_at, left_at = NULL, gone_at = NULL, declined = 0`,
      c.id, me.id, now);
    if (c.state === "ringing") this.sql.exec("UPDATE calls SET state = 'live', answered_at = ? WHERE id = ?", now, c.id);
    this.emitCall(c.id);
  }

  onCallDecline(ws, me, msg) {
    const c = this.liveCall(String(msg.call ?? ""));
    this.member(c.chat, me.id);
    if (this.callView(c.id).members.includes(me.id)) return;       // in it: hang up instead
    const now = Date.now();
    this.sql.exec(`INSERT INTO call_members (call, uid, joined_at, left_at, declined) VALUES (?, ?, ?, ?, 1)
       ON CONFLICT (call, uid) DO UPDATE SET declined = 1, left_at = excluded.left_at`, c.id, me.id, now, now);
    const declined = new Set(this.callView(c.id).declined);
    const others = this.memberIds(c.chat).filter((u) => u !== c.by);
    if (c.state === "ringing" && others.every((u) => declined.has(u))) this.endCall(c.id);
    else this.emitCall(c.id);
  }

  onCallLeave(ws, me, msg) {
    const c = this.liveCall(String(msg.call ?? ""));
    this.leaveCall(c.id, me.id);
  }

  // Someone leaves; a ringing call ends when its caller hangs up, a live one when one person is left in it.
  leaveCall(id, uid) {
    const c = this.sql.exec("SELECT * FROM calls WHERE id = ?", id).toArray()[0];
    if (!c || c.state === "ended") return;
    this.sql.exec("UPDATE call_members SET left_at = ? WHERE call = ? AND uid = ? AND left_at IS NULL", Date.now(), id, uid);
    const view = this.callView(id);
    if ((c.state === "ringing" && uid === c.by) || (c.state === "live" && view.members.length <= 1)
        || !view.members.length) this.endCall(id);
    else this.emitCall(id);
  }

  endCall(id) {
    const c = this.sql.exec("SELECT * FROM calls WHERE id = ?", id).toArray()[0];
    if (!c || c.state === "ended") return;
    const now = Date.now();
    this.sql.exec("UPDATE calls SET state = 'ended', ended_at = ? WHERE id = ?", now, id);
    this.sql.exec("UPDATE call_members SET left_at = ? WHERE call = ? AND left_at IS NULL", now, id);
    this.emitCall(id);
    const answered = c.answered_at != null;
    this.postCallLine(c.chat, c.by, { id, kind: c.kind, answered,
                                       seconds: answered ? Math.round((now - c.answered_at) / 1000) : 0 });
  }

  // The call's line in the chat: a message from the caller carrying the call's note. Its text is the
  // note in words, for clients that do not know calls; those that do draw the note and skip the text.
  postCallLine(chat, by, note) {
    if (!this.sql.exec("SELECT 1 FROM chats WHERE id = ?", chat).toArray().length) return;
    const message = this.ctx.storage.transactionSync(() => {
      const seq = this.sql.exec("UPDATE chats SET last_seq = last_seq + 1 WHERE id = ? RETURNING last_seq", chat).one().last_seq;
      const id = randomHex(8);
      this.sql.exec("INSERT INTO messages (chat, seq, id, from_id, cid, text, reply_to, at, call) VALUES (?, ?, ?, ?, ?, ?, NULL, ?, ?)",
        chat, seq, id, by, "call:" + note.id, callNoteText(note), Date.now(), JSON.stringify(note));
      return this.messageView(this.sql.exec("SELECT * FROM messages WHERE id = ?", id).one());
    });
    this.emit({ chat, kind: "message", payload: { message } });
  }

  onCallSignal(ws, me, msg) {
    this.limit(me.id + ":signal", 200);
    const c = this.liveCall(String(msg.call ?? ""));
    const members = this.callView(c.id).members;
    const to = String(msg.to ?? "");
    if (to === me.id || !members.includes(me.id) || !members.includes(to)
        || !this.inChat(c.chat, me.id) || !this.inChat(c.chat, to)) {
      refuse("not_in_call", "Both people must be in the call");
    }
    if (!msg.data || typeof msg.data !== "object" || Array.isArray(msg.data)) refuse("bad_request", "A signal carries an object");
    if (JSON.stringify(msg.data).length > SIGNAL_MAX) refuse("too_big", "A signal is at most 64 KB");
    this.deliver({ kind: "call_signal", call: c.id, from: me.id, data: msg.data }, [to]);
  }

  // The timer: the earliest of the next daily sweep and the next call deadline.
  async wake(at) {
    const current = await this.ctx.storage.getAlarm();
    if (current == null || at < current) await this.ctx.storage.setAlarm(at);
  }

  sweepCalls(now) {
    for (const c of this.sql.exec("SELECT id FROM calls WHERE state = 'ringing' AND started_at <= ?", now - RING_MS).toArray()) {
      this.endCall(c.id);
    }
    const gone = this.sql.exec(`SELECT call, uid FROM call_members WHERE left_at IS NULL AND gone_at IS NOT NULL AND gone_at <= ?
       AND call IN (SELECT id FROM calls WHERE state != 'ended')`, now - GONE_MS).toArray();
    for (const m of gone) this.leaveCall(m.call, m.uid);
  }

  nextCallDeadline(now) {
    const ring = this.sql.exec("SELECT MIN(started_at) AS t FROM calls WHERE state = 'ringing'").one().t;
    const gone = this.sql.exec(`SELECT MIN(gone_at) AS t FROM call_members WHERE left_at IS NULL AND gone_at IS NOT NULL
       AND call IN (SELECT id FROM calls WHERE state != 'ended')`).one().t;
    const times = [ring != null ? ring + RING_MS : null, gone != null ? gone + GONE_MS : null].filter((t) => t != null);
    return times.length ? Math.max(now + 1000, Math.min(...times)) : null;
  }

  onTyping(ws, me, msg) {
    const chat = String(msg.chat ?? "");
    this.member(chat, me.id);
    this.deliver({ kind: "typing", chat_id: chat, user_id: me.id }, this.memberIds(chat).filter((u) => u !== me.id));
  }
}

// [method, path, Studio method, open (no token)]
const ROUTES = [
  ["GET", /^\/v1\/health$/, "health", true],
  ["POST", /^\/v1\/register$/, "register", true],
  ["GET", /^\/v1\/turn$/, "turn"],
  ["GET", /^\/v1\/me$/, "getMe"],
  ["DELETE", /^\/v1\/me$/, "deleteMe"],
  ["PATCH", /^\/v1\/me$/, "patchMe"],
  ["PUT", /^\/v1\/me\/avatar$/, "putMyAvatar"],
  ["GET", /^\/v1\/avatar\/u\/([0-9a-f]{16})$/, "userAvatar"],
  ["GET", /^\/v1\/users$/, "searchUsers"],
  ["GET", /^\/v1\/people$/, "people"],
  ["GET", /^\/v1\/friends$/, "friends"],
  ["POST", /^\/v1\/friends\/request$/, "requestFriend"],
  ["POST", /^\/v1\/friends\/(accept|decline|cancel)$/, "answerRequest"],
  ["DELETE", /^\/v1\/friends\/([0-9a-f]{16})$/, "unfriend"],
  ["GET", /^\/v1\/chats$/, "chats"],
  ["POST", /^\/v1\/chats$/, "createChat"],
  ["PATCH", /^\/v1\/chats\/([\w]+)$/, "patchChat"],
  ["PUT", /^\/v1\/chats\/([\w]+)\/avatar$/, "putChatAvatar"],
  ["PUT", /^\/v1\/chats\/([\w]+)\/admins$/, "putAdmin"],
  ["GET", /^\/v1\/chats\/([\w]+)\/invite$/, "invite"],
  ["POST", /^\/v1\/chats\/([\w]+)\/invite$/, "invite"],
  ["GET", /^\/v1\/chats\/([\w]+)\/messages\/([0-9a-f]{16})\/readers$/, "readers"],
  ["GET", /^\/v1\/invites\/([0-9a-f]{24})$/, "inviteGet"],
  ["POST", /^\/v1\/invites\/([0-9a-f]{24})\/join$/, "join"],
  ["GET", /^\/v1\/avatar\/c\/([\w]+)$/, "chatAvatar"],
  ["POST", /^\/v1\/chats\/([\w]+)\/members$/, "postMember"],
  ["DELETE", /^\/v1\/chats\/([\w]+)\/members\/([0-9a-f]{16})$/, "deleteMember"],
  ["GET", /^\/v1\/chats\/([\w]+)\/messages$/, "history"],
  ["GET", /^\/v1\/search$/, "search"],
  ["GET", /^\/v1\/ws$/, "connect"],
  ["POST", /^\/v1\/files$/, "fileStart"],
  ["PUT", /^\/v1\/files\/([0-9a-f]{16})\/parts\/(\d{1,5})$/, "filePart"],
  ["POST", /^\/v1\/files\/([0-9a-f]{16})\/complete$/, "fileComplete"],
  ["DELETE", /^\/v1\/files\/([0-9a-f]{16})$/, "fileCancel"],
  ["GET", /^\/v1\/files\/([0-9a-f]{16})$/, "fileGet"],
  ["PUT", /^\/v1\/files\/([0-9a-f]{16})\/thumb$/, "fileThumbPut"],
  ["GET", /^\/v1\/users\/([0-9a-f]{16})\/files$/, "personFiles"],
  ["GET", /^\/v1\/files\/([0-9a-f]{16})\/thumb$/, "fileThumbGet"],
];
