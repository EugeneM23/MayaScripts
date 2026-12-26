"""Pictures, videos and voice messages in the feed (2026-12-26): how they are laid out, painted and
pressed. The feed (window.feed_class) hands itself in; what plays is the window's one player."""
import math
import os
import traceback

import maya_hubqt as hubqt
import maya_hubstyle as hubstyle

from . import look
from . import media

EDGE = 3              # logical px of the bubble round its pictures
VOICE_W = 236
VOICE_H = 40
SEEK_H = 12           # the strip at a playing video's foot that takes the hand


def _w():
    from . import window
    return window


def key_of(message):
    """What the player knows a message by: the same before and after it is sent."""
    return message.get("cid") or message.get("id")


def part_of(item, message):
    """The feed's line cut to one picture of its album."""
    return look._copy(item, message=message, album=None, pending=not message.get("seq"),
                      tick=item.tick)


def state_of(feed, item, message):
    return (feed.ctx.get("file_state") or (lambda _i: ("ready", None, "")))(part_of(item, message))


def image_of(feed, message):
    """The preview's picture, or None while it is not here."""
    try:
        from . import thumbs
        held = thumbs.cache(feed.win.session)
        up = message.get("upload") or {}
        return held.image(message.get("file"), up.get("thumb")) if held is not None else None
    except Exception:                                        # noqa: BLE001
        return None


# ---------------------------------------------------------------- where

def grid_of(feed, messages, width):
    """(rects, width, height) of a line's pictures, physical px."""
    s = feed.win.scale
    ratios = []
    for m in messages:
        measured = ((m.get("file") or {}).get("media") or {}).get("size")
        ratios.append(look.ratio_of(m, None if measured else image_of(feed, m)))
    return media.grid(ratios, width, hubstyle.px(look.MEDIA_H, s), hubstyle.px(media.GAP, s))


def lay_voice(feed, box, x, y, w):
    q = _w()._q().QtCore
    px = lambda n: hubstyle.px(n, feed.win.scale)            # noqa: E731
    side = px(34)
    play = q.QRectF(x, y + px(3), side, side)
    speed = q.QRectF(x + w - px(34), y + px(4), px(34), px(18))
    left = play.right() + px(9)
    box.voice = {"play": play, "speed": speed,
                 "wave": q.QRectF(left, y + px(3), speed.left() - px(6) - left, px(20)),
                 "text": q.QPointF(left, y + px(VOICE_H) - px(4))}


# ---------------------------------------------------------------- painted

def _circle(feed, p, c, r, icon=None, progress=None):
    """A round dark button over a picture; `progress` as an arc round it."""
    W = _w()
    q = W._q()
    s = feed.win.scale
    p.setPen(q.QtCore.Qt.NoPen)
    p.setBrush(q.QtGui.QColor(16, 17, 19, 178))
    p.drawEllipse(c, r, r)
    if icon:
        side = hubstyle.px(18, s)
        pic = hubqt.pixmap(icon, "#ffffff", side)
        p.drawPixmap(q.QtCore.QRectF(c.x() - side / 2.0, c.y() - side / 2.0, side, side), pic,
                     q.QtCore.QRectF(pic.rect()))
    if progress is not None:
        k = r - hubstyle.px(3, s)
        pen = q.QtGui.QPen(q.QtGui.QColor("#ffffff"), max(1.5, 2.0 * s))
        pen.setCapStyle(q.QtCore.Qt.RoundCap)
        p.setPen(pen)
        p.setBrush(q.QtCore.Qt.NoBrush)
        p.drawArc(q.QtCore.QRectF(c.x() - k, c.y() - k, 2 * k, 2 * k), 90 * 16,
                  -int(max(0.04, min(1.0, progress)) * 360 * 16))


def _triangle(feed, p, c, r, colour):
    q = _w()._q()
    path = q.QtGui.QPainterPath()
    path.moveTo(c.x() - r * 0.28, c.y() - r * 0.42)
    path.lineTo(c.x() + r * 0.48, c.y())
    path.lineTo(c.x() - r * 0.28, c.y() + r * 0.42)
    path.closeSubpath()
    p.setPen(q.QtCore.Qt.NoPen)
    p.setBrush(q.QtGui.QColor(colour))
    p.drawPath(path)


def _pill(feed, p, x, y, text):
    W = _w()
    q = W._q()
    px = lambda n: hubstyle.px(n, feed.win.scale)            # noqa: E731
    p.setFont(W._font(feed.font(), px(9), True))
    fm = q.QtGui.QFontMetrics(p.font())
    r = q.QtCore.QRectF(x, y, fm.horizontalAdvance(text) + px(12), px(17))
    p.setPen(q.QtCore.Qt.NoPen)
    p.setBrush(q.QtGui.QColor(16, 17, 19, 178))
    p.drawRoundedRect(r, r.height() / 2, r.height() / 2)
    p.setPen(q.QtGui.QColor("#ffffff"))
    p.drawText(r, q.QtCore.Qt.AlignCenter, text)


def paint_tiles(feed, p, box):
    W = _w()
    q = W._q()
    QtCore, QtGui = q.QtCore, q.QtGui
    px = lambda n: hubstyle.px(n, feed.win.scale)            # noqa: E731
    player = feed.win.player
    for rect, m in box.tiles:
        f = m.get("file") or {}
        mode, progress, text = state_of(feed, box.item, m)
        holds = player is not None and player.holds(key_of(m))
        image = player.image if holds and player.image is not None else image_of(feed, m)
        clip = QtGui.QPainterPath()
        r = px(9) if len(box.tiles) == 1 else px(5)
        clip.addRoundedRect(rect, r, r)
        p.save()
        p.setClipPath(clip, QtCore.Qt.IntersectClip)
        p.fillRect(rect, W._colour("#26282c"))
        if image is not None:
            x, y, w, h = media.cover(image.width(), image.height(), rect.width(), rect.height())
            p.drawImage(rect, image, QtCore.QRectF(x, y, w, h))
        p.restore()
        c = rect.center()
        big = min(px(22), min(rect.width(), rect.height()) * 0.3)
        video = f.get("kind") == "video"
        if mode in ("upload", "download"):
            _circle(feed, p, c, big, "x", progress if progress is not None else 0.0)
        elif mode == "failed":
            _circle(feed, p, c, big, "refresh")
        elif mode == "expired":
            p.fillPath(clip, QtGui.QColor(16, 17, 19, 150))
            p.setFont(W._font(feed.font(), px(9.5)))
            p.setPen(W._colour("text2"))
            p.drawText(rect, QtCore.Qt.AlignCenter | QtCore.Qt.TextWordWrap, text)
        elif video and not (holds and player.playing()):
            _circle(feed, p, c, big)
            _triangle(feed, p, c, big, "#ffffff")
        if video and mode != "expired" and rect.width() > px(70):
            whole = (f.get("media") or {}).get("seconds") or 0.0
            shown = max(0.0, (player.length() or whole) - player.seconds()) if holds else whole
            if whole or holds:
                _pill(feed, p, rect.left() + px(6), rect.top() + px(6), media.seconds_text(shown))
        if holds:
            line = QtCore.QRectF(rect.left() + px(8), rect.bottom() - px(8), rect.width() - px(16), px(3))
            p.setPen(QtCore.Qt.NoPen)
            p.setBrush(QtGui.QColor(255, 255, 255, 90))
            p.drawRoundedRect(line, px(1.5), px(1.5))
            line.setWidth(line.width() * player.share())
            p.setBrush(W._colour("accent"))
            p.drawRoundedRect(line, px(1.5), px(1.5))


def paint_voice(feed, p, box):
    W = _w()
    q = W._q()
    QtCore, QtGui = q.QtCore, q.QtGui
    px = lambda n: hubstyle.px(n, feed.win.scale)            # noqa: E731
    v, m, mine = box.voice, box.item.message, box.item.mine
    f = m.get("file") or {}
    mode, progress, _text = state_of(feed, box.item, m)
    player = feed.win.player
    holds = player is not None and player.holds(key_of(m))
    c, r = v["play"].center(), v["play"].width() / 2.0
    p.setPen(QtCore.Qt.NoPen)
    p.setBrush(W._colour("accent"))
    p.drawEllipse(v["play"])
    ink = hubstyle.TOKENS["on_accent"]
    icon = {"upload": "x", "download": "x", "failed": "refresh", "expired": "x"}.get(mode)
    if icon:
        side = px(16)
        pic = hubqt.pixmap(icon, ink, side)
        p.drawPixmap(QtCore.QRectF(c.x() - side / 2.0, c.y() - side / 2.0, side, side), pic,
                     QtCore.QRectF(pic.rect()))
        if mode in ("upload", "download"):
            pen = QtGui.QPen(QtGui.QColor(ink), max(1.0, 1.6 * feed.win.scale))
            p.setPen(pen)
            p.setBrush(QtCore.Qt.NoBrush)
            k = r - px(3)
            p.drawArc(QtCore.QRectF(c.x() - k, c.y() - k, 2 * k, 2 * k), 90 * 16,
                      -int(max(0.04, progress or 0.0) * 360 * 16))
    elif holds and player.playing():
        p.setBrush(QtGui.QColor(ink))
        for side in (-1, 1):
            p.drawRoundedRect(QtCore.QRectF(c.x() + side * r * 0.24 - r * 0.11, c.y() - r * 0.36,
                                            r * 0.22, r * 0.72), px(1), px(1))
    else:
        _triangle(feed, p, c, r, ink)
    rect = v["wave"]
    step, thick = px(4), px(2)
    count = max(1, int((rect.width() + step - thick) // step))
    levels = (f.get("media") or {}).get("wave") or [0]
    share = player.share() if holds else 0.0
    p.setPen(QtCore.Qt.NoPen)
    for i in range(count):
        a = i * len(levels) // count
        b = max(a + 1, (i + 1) * len(levels) // count)
        h = max(float(thick), max(levels[a:b]) / 31.0 * rect.height())
        done = (i + 0.5) / count <= share
        p.setBrush(W._colour("accent" if done else (look.MINE_META if mine else "muted")))
        p.drawRoundedRect(QtCore.QRectF(rect.left() + i * step, rect.bottom() - h, thick, h),
                          thick / 2.0, thick / 2.0)
    whole = (f.get("media") or {}).get("seconds") or 0.0
    said = media.seconds_text(whole)
    if mode == "expired":
        said = u"истекло"
    elif holds:
        said = media.seconds_text(player.seconds()) + " / " + said
    p.setFont(feed._meta_font())
    p.setPen(W._colour(look.MINE_META if mine else "muted"))
    p.drawText(v["text"], said)
    if holds:
        p.setPen(QtGui.QPen(W._colour("accent", 0.55), max(1.0, feed.win.scale)))
        p.setBrush(QtGui.QColor(0, 0, 0, 36))
        p.drawRoundedRect(v["speed"].adjusted(0.5, 0.5, -0.5, -0.5), px(8), px(8))
        p.setPen(W._colour("accent_text"))
        p.setFont(W._font(feed.font(), px(9), True))
        p.drawText(v["speed"], QtCore.Qt.AlignCenter, media.speed_text(player.speed))


# ---------------------------------------------------------------- under the hand

def at(feed, box, point):
    """What of a line's pictures or voice stands under the point: "tile:<n>", "voice:<part>", ""."""
    for i, (rect, _m) in enumerate(box.tiles):
        if rect.contains(point):
            return "tile:%d" % i
    if box.voice is not None:
        for name in ("play", "speed", "wave"):
            if box.voice[name].contains(point):
                return "voice:" + name
    return ""


def message_at(box, where):
    """The one picture of the line that `where` names, else None."""
    if where.startswith("tile:"):
        return box.tiles[int(where[5:])][1]
    return None


def press(feed, box, where, pos):
    win = feed.win
    item = box.item
    if where.startswith("tile:"):
        rect, m = box.tiles[int(where[5:])]
    else:
        rect, m = None, item.message
    part = part_of(item, m)
    f = m.get("file") or {}
    mode, _progress, _text = state_of(feed, item, m)
    if mode == "upload":
        win.session.discard(m.get("cid"))
        win.refresh()
    elif mode == "failed":
        win.retry(part)
    elif mode == "download":
        entry = win.session.state.downloads.get(f.get("id"))
        if entry:
            entry["cancelled"] = True
    elif mode == "expired":
        win.say(u"Файл истёк: он хранится 30 дней")
    elif f.get("kind") == "image":
        win.view_picture(m)
    else:
        player = win.need_player()
        if where == "voice:speed" and player.holds(key_of(m)):
            player.set_speed(media.next_speed(player.speed))
        elif where == "voice:wave" and player.holds(key_of(m)):
            wave = box.voice["wave"]
            player.seek((pos.x() - wave.left()) / wave.width())
        elif rect is not None and player.holds(key_of(m)) \
                and pos.y() > rect.bottom() - hubstyle.px(SEEK_H + 4, win.scale):
            player.seek((pos.x() - rect.left()) / rect.width())
        else:
            win.play(m)


# ---------------------------------------------------------------- the window's part

class Playing(object):
    """What the window does with its player and its pictures: mixed into ChatWindow."""

    player = None

    def need_player(self):
        if self.player is None:
            self.player = media.player_class()(self.root)
            self.player.changed.connect(self._played)
            self._played_key = None
        return self.player

    def _played(self):
        """Only the message that plays is painted again; both when it changes."""
        if self.root is None or self.player is None:
            return
        if self.player.error:
            error, self.player.error = self.player.error, ""
            self.say(u"Не играет: %s" % error)
        key = self.player.key
        if key != self._played_key:
            self._played_key = key
            self.feed.update()
            return
        for box in self.feed.boxes:
            if box.item.kind == "msg" and any(key_of(m) == key for m in
                                              box.item.album or [box.item.message]):
                self.feed.update(box.rect.toAlignedRect())
                return

    def stop_playing(self):
        if self.player is not None:
            self.player.stop()

    def play(self, message):
        """A video or a voice message plays or stops where it stands; fetched first."""
        from . import files
        f = message.get("file") or {}
        chat = self.chat

        def go(path):
            if self.root is not None and self.chat == chat:
                try:
                    self.need_player().toggle(key_of(message), path, f.get("kind"))
                except Exception as exc:                     # noqa: BLE001
                    traceback.print_exc()
                    self.say(u"Не играет: %s" % exc)
        try:
            if not files.fetch(self.session, f, go):
                self.refresh()
        except Exception as exc:                             # noqa: BLE001
            self.say(getattr(exc, "text", None) or str(exc))

    def view_picture(self, message):
        """A picture large; the arrows go through the chat's pictures."""
        from . import files

        def shown(m, then):
            try:
                if not files.fetch(self.session, m["file"], then):
                    self.refresh()
            except Exception as exc:                         # noqa: BLE001
                self.say(getattr(exc, "text", None) or str(exc))

        at_ = [message.get("id")]

        def turn(viewer, step):
            all_ = [m for m in self.session.state.messages.get(message.get("chat"), [])
                    if files.is_image(m.get("file")) and not m["file"].get("expired")
                    and not m.get("deleted")]
            ids = [m["id"] for m in all_]
            i = (ids.index(at_[0]) if at_[0] in ids else -1) + step
            if not 0 <= i < len(all_):
                return
            at_[0] = ids[i]
            shown(all_[i], lambda path, i=ids[i]: viewer.show_path(path)
                  if hubqt._valid(viewer) and at_[0] == i else None)

        shown(message, lambda path: files.show_picture(path, message.get("file"), self.scale, turn))

    def send_paths(self, paths):
        """Files into the open chat: pictures and videos together as an album, the rest one by one."""
        from . import files
        seen = [p for p in paths if files.kind_of(p) in look.MEDIA]
        rest = [p for p in paths if p not in seen]
        sent = 0
        if len(seen) == 1:
            sent += 1 if self.send_path(seen[0]) else 0
        elif seen:
            cids = self._sent_file(lambda: files.send_album(self.session, self.chat, seen,
                                                            self._caption()), "album")
            sent += len(cids or ())
        for path in rest:
            sent += 1 if self.send_path(path) else 0
        return sent
