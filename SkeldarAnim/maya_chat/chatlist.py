"""The list of chats, one person's own of it: pinned, muted, archived, marked unread, folders,
drafts (2026-12-25). The server keeps all of it, so Maya and Unreal show the same list.

The top half is pure; the bottom is the window's menus.
"""
import time

HOUR = 3600 * 1000
FOREVER = -1
MUTES = ((u"На 1 час", HOUR), (u"На 8 часов", 8 * HOUR), (u"Навсегда", FOREVER))
ARCHIVE = "archive"             # the tab behind the archive's row
FOLDER = "f:"                   # a folder's tab is this and its id
DRAFT = u"Черновик"
DRAFT_WAIT_MS = 900             # a draft goes to the server when the typing pauses


def now_ms():
    return int(time.time() * 1000)


def prefs(chat):
    return (chat or {}).get("prefs") or {}


def pinned(chat):
    return int(prefs(chat).get("pin") or 0)


def muted(chat, now=None):
    until = int(prefs(chat).get("mute") or 0)
    return until == FOREVER or until > (now_ms() if now is None else now)


def archived(chat):
    return bool(prefs(chat).get("archived"))


def draft(chat):
    return ((chat or {}).get("draft") or {}).get("text") or ""


def unread(chat):
    """How many unread; a chat only marked so counts for one."""
    return int((chat or {}).get("unread") or 0) or (1 if prefs(chat).get("unread") else 0)


def loud(chat, now=None):
    """Whether what is unread in it is told of: not muted, not archived."""
    return not archived(chat) and not muted(chat, now)


def tabs(folders, base):
    """[(key, label)]: the three that always stand, then one's own folders."""
    return list(base) + [(FOLDER + f["id"], f["name"]) for f in folders or []]


def folder_of(tab, folders):
    if not str(tab or "").startswith(FOLDER):
        return None
    return next((f for f in folders or [] if FOLDER + f["id"] == tab), None)


def with_chat(folders, folder_id, chat_id, on):
    """The folders with a chat put into one of them, or taken out."""
    out = []
    for f in folders or []:
        chats = [c for c in f["chats"] if c != chat_id or f["id"] != folder_id]
        if on and f["id"] == folder_id:
            chats.append(chat_id)
        out.append(dict(f, chats=chats))
    return out


def moved(folders, folder_id, by):
    out = list(folders or [])
    at = next((i for i, f in enumerate(out) if f["id"] == folder_id), None)
    if at is None:
        return out
    f = out.pop(at)
    out.insert(max(0, min(len(out), at + by)), f)
    return out


# ------------------------------------------------------------------ the window's

def _folders(win):
    return list(getattr(win.session.state, "folders", None) or [])


def _ask(win, fn):
    return win._asked(fn)


def set_folders(win, folders):
    return _ask(win, lambda: win.session.set_folders(folders))


def new_folder(win, chat_id=None):
    name = win.ask_name(u"Новая папка", "")
    if not name:
        return False
    return set_folders(win, _folders(win) + [{"id": "", "name": name,
                                              "chats": [chat_id] if chat_id else []}])


def rename_folder(win, folder):
    name = win.ask_name(u"Имя папки", folder["name"])
    if not name or name == folder["name"]:
        return False
    return set_folders(win, [dict(f, name=name) if f["id"] == folder["id"] else f
                             for f in _folders(win)])


def chat_rows(win, chat_id):
    """A chat row's menu: (label, press), (label, [rows]), (label, press, checked) or None."""
    c = win.session.state.chats.get(chat_id)
    if c is None:
        return []

    def own(**what):
        return lambda: _ask(win, lambda: win.session.set_prefs(chat_id, **what))

    rows = []
    if not archived(c):
        rows.append((u"Открепить", own(pin=False)) if pinned(c) else (u"Закрепить", own(pin=True)))
    if muted(c):
        rows.append((u"Включить звук", own(mute=0)))
    else:
        rows.append((u"Без звука", [
            (label, (lambda t: lambda: own(mute=t if t < 0 else now_ms() + t)())(length))
            for label, length in MUTES]))
    if unread(c):
        rows.append((u"Отметить прочитанным",
                     lambda: _ask(win, lambda: win.session.read(chat_id))))
    else:
        rows.append((u"Отметить непрочитанным", own(unread=True)))
    rows.append((u"Вернуть из архива", own(archived=False)) if archived(c)
                else (u"В архив", own(archived=True)))
    rows.append(None)
    folders = _folders(win)
    inside = [(f["name"], (lambda fid, on: lambda: set_folders(
        win, with_chat(_folders(win), fid, chat_id, on)))(f["id"], chat_id not in f["chats"]),
        chat_id in f["chats"]) for f in folders]
    if inside:
        inside.append(None)
    inside.append((u"Новая папка…", lambda: new_folder(win, chat_id)))
    rows.append((u"В папку", inside))
    return rows


def tab_rows(win, key):
    f = folder_of(key, _folders(win))
    rows = []
    if f is not None:
        fid = f["id"]
        at = [x["id"] for x in _folders(win)].index(fid)
        rows.append((u"Переименовать…", lambda: rename_folder(win, f)))
        if at > 0:
            rows.append((u"Левее", lambda: set_folders(win, moved(_folders(win), fid, -1))))
        if at < len(_folders(win)) - 1:
            rows.append((u"Правее", lambda: set_folders(win, moved(_folders(win), fid, 1))))
        rows.append((u"Удалить папку", lambda: set_folders(
            win, [x for x in _folders(win) if x["id"] != fid])))
        rows.append(None)
    rows.append((u"Новая папка…", lambda: new_folder(win)))
    return rows


def menu(win, rows, point):
    from . import window as W
    QtWidgets = W._q().QtWidgets

    def fill(out, rows):
        for row in rows:
            if row is None:
                out.addSeparator()
            elif isinstance(row[1], list):
                sub = QtWidgets.QMenu(row[0], out)
                W._menu_icon(sub.menuAction(), row[0], win.scale)
                fill(sub, row[1])
                out.addMenu(sub)
            else:
                act = out.addAction(row[0].replace("&", "&&"))
                W._menu_icon(act, row[0], win.scale)
                if len(row) > 2:
                    act.setCheckable(True)
                    act.setChecked(bool(row[2]))
                act.triggered.connect(lambda *_a, f=row[1]: f())

    if not rows:
        return None
    out = QtWidgets.QMenu(win.root)
    out.setObjectName("skeldarChatListMenu")
    fill(out, rows)
    out.popup(point)
    win._menu = out
    return out
