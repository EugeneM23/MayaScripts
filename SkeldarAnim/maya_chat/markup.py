"""How a message's text is dressed, as in Telegram (2026-12-25). Stdlib only (a test pins it).

The marks travel in the text itself, so an older client shows them as they were typed:
**bold**  __italic__  ~~struck~~  ||spoiler||  `code`  ```a block of code```  and @nick.
Unreal reads them by the same rules (SkeldarChatData.cpp, Marks()).
"""
import collections
import re

LINK = re.compile(r"https?://[^\s<>\"']+")
TRAILING = ".,;:!?)]}'\""
NICK = re.compile(r"@([A-Za-z0-9_]{3,24})(?!\w)")
PAIRS = (("**", "b"), ("__", "i"), ("~~", "s"), ("||", "spoiler"))
HIDDEN = u"\u2592"

#  kind: text | link | nick | code | block; marks: any of "b", "i", "s";
#  spoiler: which one of the text's spoilers it lies in, or None
Piece = collections.namedtuple("Piece", "kind text marks spoiler")


def _word(ch):
    return ch.isalnum() or ch == "_"


def _closer(text, start, token):
    """Where the pair opened just before `start` closes, or -1."""
    if start >= len(text) or text[start].isspace():
        return -1
    at = text.find(token, start + 1)
    while at >= 0:
        end = at + len(token)
        if not text[at - 1].isspace() and not (
                token == "__" and end < len(text) and _word(text[end])):
            return at
        at = text.find(token, at + 1)
    return -1


def _read(text, marks, spoiler, out, count):
    plain, i = [], 0

    def flush():
        if plain:
            out.append(Piece("text", "".join(plain), marks, spoiler))
            del plain[:]

    while i < len(text):
        ch = text[i]
        before = text[i - 1] if i else ""
        if ch == "`":
            if text.startswith("```", i):
                end = text.find("```", i + 3)
                if end > 0 and text[i + 3:end].strip():
                    flush()
                    out.append(Piece("block", text[i + 3:end].strip("\n"), marks, spoiler))
                    i = end + 3
                    continue
            else:
                end = text.find("`", i + 1)
                if end > i + 1 and "\n" not in text[i:end]:
                    flush()
                    out.append(Piece("code", text[i + 1:end], marks, spoiler))
                    i = end + 1
                    continue
        elif ch == "h":
            found = LINK.match(text, i)
            url = found.group(0).rstrip(TRAILING) if found else ""
            if url and not url.endswith("//"):
                flush()
                out.append(Piece("link", url, marks, spoiler))
                i += len(url)
                continue
        elif ch == "@" and not (before and (_word(before) or before == "@")):
            found = NICK.match(text, i)
            if found:
                flush()
                out.append(Piece("nick", found.group(0), marks, spoiler))
                i = found.end()
                continue
        else:
            hit = None
            for token, mark in PAIRS:
                if not text.startswith(token, i) or mark in marks \
                        or (mark == "spoiler" and spoiler is not None) \
                        or (token == "__" and before and _word(before)):
                    continue
                end = _closer(text, i + 2, token)
                if end > 0:
                    hit = (mark, end)
                break
            if hit:
                flush()
                mark, end = hit
                inside = spoiler
                if mark == "spoiler":
                    inside = count[0]
                    count[0] += 1
                _read(text[i + 2:end], marks if mark == "spoiler" else marks | {mark},
                      inside, out, count)
                i = end + 2
                continue
        plain.append(ch)
        i += 1
    flush()


def pieces(text):
    out = []
    _read(str(text or ""), frozenset(), None, out, [0])
    return out


def plain(text, open_all=False):
    """The text without its marks; a spoiler's words are covered unless `open_all`."""
    out = []
    for p in pieces(text):
        out.append(p.text if open_all or p.spoiler is None
                   else "".join(c if c.isspace() else HIDDEN for c in p.text))
    return "".join(out)


def names(text, nick):
    """Whether the text calls @nick."""
    nick = str(nick or "").lower()
    return bool(nick) and "@" in (text or "") and any(
        p.kind == "nick" and p.text[1:].lower() == nick for p in pieces(text))


def wrapped(text, start, end, token):
    """(text, start, end) with the selection put between `token`s, or taken out of them."""
    part = text[start:end]
    n = len(token)
    if len(part) > 2 * n and part.startswith(token) and part.endswith(token):
        return text[:start] + part[n:-n] + text[end:], start, end - 2 * n
    if text[max(0, start - n):start] == token and text[end:end + n] == token:
        return text[:start - n] + part + text[end + n:], start - n, end - n
    return text[:start] + token + part + token + text[end:], start + n, end + n


def calling(text, at):
    """What is being typed after an @ just before the cursor `at`: (where the @ is, the word),
    or None."""
    found = re.search(r"(?:^|[^\w@])@(\w{0,24})$", text[:at])
    return (at - len(found.group(1)) - 1, found.group(1)) if found else None


def snippet(text, query, before=24):
    """The found message as a line that begins near the first word looked for."""
    line = " ".join(plain(text).split())
    low = line.lower().replace(u"ё", u"е")
    at = min([i for i in (low.find(w) for w in query.lower().replace(u"ё", u"е").split())
              if i >= 0] or [0])
    if at <= before:
        return line
    cut = line.rfind(" ", 0, at - before // 2)
    return u"…" + line[cut + 1 if cut > 0 else at:]
