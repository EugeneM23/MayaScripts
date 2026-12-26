"""People and groups (2026-12-26), the pure half: a status, what one may do in a group, an
invitation's address, who has read. Stdlib only. The panels are groups.py's.
"""
import re
import time

RIGHTS = {"write": True, "add": False, "pin": True, "info": False}      # as the server's: before rights were
RIGHT_LABELS = (("write", u"Писать сообщения"), ("add", u"Добавлять людей и приглашать"),
                ("pin", u"Закреплять сообщения"), ("info", u"Менять название, картинку и описание"))
INVITE = re.compile(r"https?://[^\s/]+/join/([0-9a-f]{24})(?![0-9a-f])")
STATUS_MAX = 70
ABOUT_MAX = 255
HOUR = 3600 * 1000
#  how long a status stands: ms from now, 0 until it is taken off, "day" to the day's end
LASTING = ((0, u"Пока не сниму"), (HOUR, u"1 час"), (4 * HOUR, u"4 часа"), ("day", u"До конца дня"),
           (7 * 24 * HOUR, u"Неделю"))
READY = ((u"🎯", u"В работе, не отвлекайте"), (u"🍽️", u"На обеде"), (u"📞", u"На созвоне"),
         (u"🤒", u"Болею"), (u"🌴", u"В отпуске"))


def _now_ms():
    return int(time.time() * 1000)


def status_of(user, now_ms=None):
    """{emoji, text, until} while it stands, else None."""
    s = (user or {}).get("status")
    if not s or (s.get("until") and s["until"] <= (_now_ms() if now_ms is None else now_ms)):
        return None
    return s if s.get("emoji") or s.get("text") else None


def status_text(user, now_ms=None):
    s = status_of(user, now_ms)
    return " ".join(x for x in (s.get("emoji"), s.get("text")) if x) if s else ""


def status_emoji(user, now_ms=None):
    """What stands beside the name: the status's emoji, a speech bubble for words alone."""
    s = status_of(user, now_ms)
    return (s.get("emoji") or u"💬") if s else ""


def until_of(lasting, now_ms=None):
    now_ms = _now_ms() if now_ms is None else now_ms
    if lasting == "day":
        t = time.localtime(now_ms / 1000.0)
        return int(time.mktime((t.tm_year, t.tm_mon, t.tm_mday + 1, 0, 0, 0, 0, 0, -1)) * 1000)
    return now_ms + int(lasting) if lasting else 0


# ---------------------------------------------------------------------- a group
def member(chat, uid):
    return next((m for m in (chat or {}).get("members") or () if m.get("id") == uid), None)


def is_owner(chat, uid):
    return bool(uid) and (chat or {}).get("admin") == uid


def leads(chat, uid):
    """The group's owner or one of its admins."""
    return is_owner(chat, uid) or (member(chat, uid) or {}).get("role") == "admin"


def can(chat, uid, what):
    """May they write / add / pin / change its info here? In a chat for two, always."""
    if not chat or chat.get("kind") != "group":
        return True
    return bool(dict(RIGHTS, **(chat.get("rights") or {})).get(what)) or leads(chat, uid)


def can_remove(chat, me_id, uid):
    """An admin removes members, the owner admins too; oneself is left, not removed."""
    return uid != me_id and (is_owner(chat, me_id) or (leads(chat, me_id) and not leads(chat, uid)))


def role_text(chat, uid):
    return u"владелец" if is_owner(chat, uid) else u"админ" if leads(chat, uid) else ""


def members_first(chat, name_of):
    """The members: the owner, the admins, then the rest by name."""
    return sorted((chat or {}).get("members") or (), key=lambda m: (
        not is_owner(chat, m.get("id")), not leads(chat, m.get("id")), name_of(m).lower()))


def people_text(n):
    last, two = n % 10, n % 100
    word = u"участник" if last == 1 and two != 11 else \
        u"участника" if 2 <= last <= 4 and not 12 <= two <= 14 else u"участников"
    return u"%d %s" % (n, word)


# ---------------------------------------------------------------------- an invitation
def invite_link(server, code):
    return server.rstrip("/") + "/join/" + code


def invite_code(text):
    """The code in an invitation's address, or None."""
    found = INVITE.search(text or "")
    return found.group(1) if found else None


# ---------------------------------------------------------------------- who has read
def readers_rows(chat, readers, author, name_of, when):
    """[(name, when)] of those who have read, then [names] of those who have not."""
    known = dict((r.get("user"), r.get("at")) for r in readers or ())
    read, rest = [], []
    for m in (chat or {}).get("members") or ():
        uid = m.get("id")
        if uid in known:
            read.append((known[uid] or 0, name_of(m), when(known[uid]) if known[uid] else ""))
        elif uid != author:
            rest.append(name_of(m))
    read.sort(key=lambda r: (not r[0], r[0], r[1].lower()))
    return [(name, at) for _t, name, at in read], sorted(rest, key=lambda n: n.lower())
