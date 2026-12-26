"""Albums, videos and voice messages of the chat (2026-12-26). No Maya and no Qt at import.

- `grid`: where the pictures of an album stand (rows whose pictures share a height). Pure.
- A voice message is a 16 kHz mono 16-bit WAV with its wave (bars 0..31) beside it, so it draws
  before it is downloaded. `Recorder` takes the microphone through Qt; `stretch` makes it x1.5 / x2
  without a higher voice.
- `Player`: the one thing that plays in the window - a voice message or a video. A video's frames
  come as pictures the feed paints in the message itself.
- `probe`: a video's first picture, size and length, read before it is sent.
"""
import math
import os
import time
import traceback
import wave as _wave

RATE = 16000              # a voice message's samples a second
BARS = 64                 # a voice message's wave
LONGEST = 15 * 60.0       # s
SHORTEST = 0.5            # s: less is a press by mistake
SPEEDS = (1.0, 1.5, 2.0)
PROBE_S = 6.0             # a video that will not open in this long goes without its picture
GAP = 3                   # logical px between an album's pictures
MIC_LABEL_VAR = "skeldarChatCallMicLabel"       # the microphone chosen for the calls

_CLASSES = {}


# ---------------------------------------------------------------- where an album's pictures stand

def grid(ratios, width, most, gap=GAP):
    """(rects [(x, y, w, h)], width, height) of pictures of these width / height ratios in their
    order. One stands as large as fits; several in rows of one height, the division whose rows are
    nearest a pleasant height, no taller than `most`."""
    ratios = [min(3.0, max(0.4, float(r or 1.0))) for r in ratios]
    n = len(ratios)
    if not n:
        return [], 0.0, 0.0
    if n == 1:
        w, h = float(width), width / ratios[0]
        if h > most:
            w, h = max(width * 0.45, most * ratios[0]), float(most)
        return [(0.0, 0.0, w, h)], w, h
    best = None
    want = width * (0.62 if n == 2 else 0.46)
    for cuts in range(1 << (n - 1)):
        rows, row = [], [0]
        for i in range(1, n):
            if cuts >> (i - 1) & 1:
                rows.append(row)
                row = []
            row.append(i)
        rows.append(row)
        if any(len(r) > 4 for r in rows):
            continue
        high = [min(width * 0.8, (width - gap * (len(r) - 1)) / sum(ratios[i] for i in r))
                for r in rows]
        total = sum(high) + gap * (len(rows) - 1)
        cost = sum((h / want - 1.0) ** 2 for h in high) / len(high) \
            + 4.0 * max(0.0, total / most - 1.0) \
            + 0.02 * sum(1 for a, b in zip(rows, rows[1:]) if len(a) > len(b))
        if best is None or cost < best[0] - 1e-9:
            best = (cost, rows, high, total)
    _cost, rows, high, total = best
    k = min(1.0, (most - gap * (len(rows) - 1)) / max(1e-6, sum(high)))
    out, y = [None] * n, 0.0
    for r, h in zip(rows, high):
        h *= k
        room, x = width - gap * (len(r) - 1), 0.0
        whole = sum(ratios[i] for i in r)
        for i in r:
            w = room * ratios[i] / whole
            out[i] = (x, y, w, h)
            x += w + gap
        y += h + gap
    return out, float(width), y - gap


def cover(w, h, box_w, box_h):
    """The part (x, y, w, h) of a w x h picture that fills a box of another shape."""
    if min(w, h, box_w, box_h) <= 0:
        return 0.0, 0.0, float(w), float(h)
    k = min(w / float(box_w), h / float(box_h))
    cw, ch = box_w * k, box_h * k
    return (w - cw) / 2.0, (h - ch) / 2.0, cw, ch


def seconds_text(seconds):
    """0:07, 12:03, 1:02:03."""
    s = int(max(0.0, seconds or 0.0) + 0.5)
    if s >= 3600:
        return "%d:%02d:%02d" % (s // 3600, s // 60 % 60, s % 60)
    return "%d:%02d" % (s // 60, s % 60)


def speed_text(speed):
    return u"%g×" % speed


def next_speed(speed):
    return SPEEDS[(SPEEDS.index(speed) + 1) % len(SPEEDS)] if speed in SPEEDS else SPEEDS[0]


# ---------------------------------------------------------------- the sound itself

def mono(data, sample, channels, rate):
    """Raw bytes of a microphone (`sample`: u8, i16, i32 or f32) as RATE mono floats -1..1."""
    import numpy as np
    kind = {"u8": np.uint8, "i16": np.int16, "i32": np.int32, "f32": np.float32}[sample]
    size = np.dtype(kind).itemsize * channels
    x = np.frombuffer(data[:len(data) // size * size], dtype=kind).astype(np.float64)
    if sample == "u8":
        x = (x - 128.0) / 128.0
    elif sample != "f32":
        x /= float(np.iinfo(kind).max)
    x = x.reshape(-1, channels).mean(axis=1)
    if rate == RATE or not len(x):
        return x
    count = int(round(len(x) * RATE / float(rate)))
    if count < 1:
        return x[:0]
    # the whole of it at once: what the new rate cannot hold is cut, nothing folds back
    spectrum = np.fft.rfft(x)
    bins = count // 2 + 1
    fit = np.zeros(bins, dtype=complex)
    keep = min(bins, len(spectrum))
    fit[:keep] = spectrum[:keep]
    return np.fft.irfft(fit, count) * (count / float(len(x)))


def louder(x):
    """A quiet microphone brought up, at most six times."""
    import numpy as np
    peak = float(np.abs(x).max()) if len(x) else 0.0
    return x * min(6.0, max(1.0, 0.7 / peak)) if peak > 1e-3 else x


def bars(x, count=BARS):
    """The wave drawn under a voice message: `count` whole numbers 0..31, its loudest 31."""
    import numpy as np
    if not len(x):
        return [0] * count
    edges = np.linspace(0, len(x), count + 1).astype(int)
    level = np.array([math.sqrt(float(np.mean(x[a:max(b, a + 1)] ** 2))) if a < len(x) else 0.0
                      for a, b in zip(edges, edges[1:])])
    top = float(level.max())
    return [int(round(31 * (v / top) ** 0.7)) for v in level] if top > 1e-5 else [0] * count


def write_wav(path, x, rate=RATE):
    import numpy as np
    with _wave.open(path, "wb") as out:
        out.setnchannels(1)
        out.setsampwidth(2)
        out.setframerate(rate)
        out.writeframes((np.clip(x, -1.0, 1.0) * 32767).astype("<i2").tobytes())


def read_wav(path):
    """(samples -1..1, rate); a stereo one is mixed down."""
    with _wave.open(path, "rb") as f:
        kind = {1: "u8", 2: "i16", 4: "i32"}[f.getsampwidth()]
        rate = f.getframerate()
        import numpy as np
        data = f.readframes(f.getnframes())
        x = np.frombuffer(data, {"u8": np.uint8, "i16": np.int16, "i32": np.int32}[kind]).astype(float)
        x = (x - 128) / 128.0 if kind == "u8" else x / float(1 << (8 * f.getsampwidth() - 1))
        return x.reshape(-1, f.getnchannels()).mean(axis=1), rate


def stretch(x, speed, rate=RATE):
    """The same voice, faster: pieces of 40 ms laid over each other where they fit best."""
    import numpy as np
    if speed == 1.0 or len(x) < rate // 5:
        return x
    size = int(rate * 0.04) // 2 * 2
    hop, look = size // 2, int(rate * 0.012)
    window = 0.5 - 0.5 * np.cos(2 * np.pi * np.arange(size) / size)
    count = int((len(x) / speed - size) // hop)
    padded = np.concatenate([np.zeros(look), x, np.zeros(size + 2 * look + hop)])
    out = np.zeros(count * hop + size)
    at = look
    out[:hop] = padded[at:at + hop]
    out[hop:size] = padded[at + hop:at + size] * window[hop:]
    for i in range(1, count + 1):
        natural = padded[at + hop:at + hop + size]
        near = look + int(i * hop * speed)
        room = padded[max(0, near - look):near + look + size]
        if len(room) < size or len(natural) < size:
            break
        score = np.correlate(room, natural, "valid")
        energy = np.cumsum(np.concatenate([[0.0], room ** 2]))
        score = score / np.sqrt(np.maximum(energy[size:] - energy[:-size], 1e-9))
        at = max(0, near - look) + int(np.argmax(score))
        piece = padded[at:at + size]
        end = min(len(out), i * hop + size)
        out[i * hop:end] += (piece * window)[:end - i * hop]
    return out


def at_speed(path, speed):
    """The file that plays `path` at `speed`: itself, or its faster copy made once beside it."""
    if speed == 1.0:
        return path
    out = "%s.x%d.wav" % (os.path.splitext(path)[0], int(round(speed * 10)))
    if not os.path.isfile(out):
        x, rate = read_wav(path)
        write_wav(out + ".part", stretch(x, speed, rate), rate)
        os.replace(out + ".part", out)
    return out


# ---------------------------------------------------------------- the microphone

def _qt():
    from PySide6 import QtCore, QtMultimedia
    return QtCore, QtMultimedia


def microphone(label=""):
    """The microphone chosen for the calls while it is there, else the system's; None: none."""
    _core, mm = _qt()
    found = mm.QMediaDevices.audioInputs()
    for device in found:
        if label and device.description() and device.description() in label:
            return device
    default = mm.QMediaDevices.defaultAudioInput()
    return default if not default.isNull() else (found[0] if found else None)


class Recorder(object):
    """The microphone, from `start` to `stop`. `level()` 0..1 is how loud it is now."""

    def __init__(self, label=""):
        self.label = label
        self.source = self.pipe = None
        self.data = bytearray()
        self.sample, self.channels, self.rate = "i16", 1, RATE
        self.began = 0.0
        self.levels = []

    def start(self):
        """"" when it records, else why not."""
        core, mm = _qt()
        device = microphone(self.label)
        if device is None:
            return u"Микрофон не найден"
        fmt = mm.QAudioFormat()
        fmt.setSampleRate(RATE)
        fmt.setChannelCount(1)
        fmt.setSampleFormat(mm.QAudioFormat.Int16)
        if not device.isFormatSupported(fmt):
            fmt = device.preferredFormat()
        kinds = {mm.QAudioFormat.UInt8: "u8", mm.QAudioFormat.Int16: "i16",
                 mm.QAudioFormat.Int32: "i32", mm.QAudioFormat.Float: "f32"}
        self.sample = kinds.get(fmt.sampleFormat())
        self.channels, self.rate = fmt.channelCount(), fmt.sampleRate()
        if self.sample is None or self.channels < 1 or self.rate < 1:
            return u"Микрофон не отдаёт звук"
        self.source = mm.QAudioSource(device, fmt)
        self.pipe = self.source.start()
        if self.pipe is None or self.source.error() != mm.QtAudio.NoError:
            self.cancel()
            return u"Микрофон занят или запрещён в настройках Windows"
        self.pipe.readyRead.connect(self._read)
        self.began = time.monotonic()
        return ""

    def _read(self):
        if self.pipe is not None:
            self.take(bytes(self.pipe.readAll().data()))

    def take(self, data):
        if not data:
            return
        self.data += data
        try:
            x = mono(data, self.sample, self.channels, RATE)
            self.levels.append(min(1.0, 4.0 * float((x ** 2).mean()) ** 0.5) if len(x) else 0.0)
        except Exception:                                    # noqa: BLE001
            traceback.print_exc()

    def seconds(self):
        return time.monotonic() - self.began if self.began else 0.0

    def cancel(self):
        source, self.source, self.pipe = self.source, None, None
        self.began = 0.0
        if source is not None:
            try:
                source.stop()
            except RuntimeError:
                pass

    def stop(self):
        """What was said, as samples ready to be sent."""
        self._read()
        self.cancel()
        return louder(mono(bytes(self.data), self.sample, self.channels, self.rate))


# ---------------------------------------------------------------- what plays

def picture(frame):
    """A frame as it is to be seen: a phone's turn is on the frame, and Qt leaves it there."""
    image = frame.toImage()
    turn = getattr(frame.rotation(), "value", 0)
    if turn and not image.isNull() and not getattr(frame.surfaceFormat().rotation(), "value", 0):
        from PySide6 import QtGui
        image = image.transformed(QtGui.QTransform().rotate(turn))
    return image


def player_class():
    if "player" not in _CLASSES:
        core, mm = _qt()

        class Player(core.QObject):
            """One voice message or video at a time; `changed` whenever there is something to draw."""

            changed = core.Signal()

            def __init__(self, parent=None):
                super(Player, self).__init__(parent)
                self.key = self.kind = self.path = None
                self.speed = 1.0
                self.image = None
                self.error = ""
                self._to = None           # s: where it goes once the file is open
                self._run = False
                self.out = mm.QAudioOutput(self)
                self.sink = mm.QVideoSink(self)
                self.sink.videoFrameChanged.connect(self._frame)
                self.it = mm.QMediaPlayer(self)
                self.it.setAudioOutput(self.out)
                self.it.mediaStatusChanged.connect(self._status)
                self.it.positionChanged.connect(self._moved)
                self.it.errorOccurred.connect(self._bad)
                #  a voice's position comes in steps of its own: the line moves by this
                self.beat = core.QTimer(self)
                self.beat.setInterval(50)
                self.beat.timeout.connect(self.changed.emit)

            # -------------------------------------------------- what it is asked
            def playing(self, key=None):
                return self.key is not None and (key is None or key == self.key) \
                    and self.it.playbackState() == mm.QMediaPlayer.PlayingState

            def holds(self, key):
                return key is not None and key == self.key

            def _k(self):
                return self.speed if self.kind == "voice" else 1.0

            def seconds(self):
                return self._to if self._to is not None else self.it.position() / 1000.0 * self._k()

            def length(self):
                return self.it.duration() / 1000.0 * self._k()

            def share(self):
                whole = self.length()
                return min(1.0, max(0.0, self.seconds() / whole)) if whole > 0 else 0.0

            # -------------------------------------------------- what it is told
            def toggle(self, key, path, kind):
                if key == self.key:
                    if self.playing():
                        self.it.pause()
                        self.beat.stop()
                    else:
                        self.it.play()
                        self._beats()
                    self.changed.emit()
                    return
                self.stop()
                self.key, self.kind, self.path = key, kind, path
                self._open(0.0, True)

            def _open(self, at, run):
                self.error, self._run = "", run
                self._to = at if at > 0 else None
                path = at_speed(self.path, self.speed) if self.kind == "voice" else self.path
                self.it.setVideoSink(self.sink if self.kind == "video" else None)
                self.it.setSource(core.QUrl.fromLocalFile(path))
                if run:
                    self.it.play()
                self._beats()
                self.changed.emit()

            def _beats(self):
                if self.kind == "voice" and self._run:
                    self.beat.start()

            def set_speed(self, speed):
                if speed == self.speed:
                    return
                at, run = self.seconds(), self.playing()
                self.speed = speed
                if self.kind == "voice" and self.key is not None:
                    self.it.stop()
                    self._open(at, run)
                self.changed.emit()

            def seek(self, share):
                whole = self.length()
                if self.key is not None and whole > 0:
                    self.it.setPosition(int(min(0.999, max(0.0, share)) * whole * 1000.0 / self._k()))
                    self.changed.emit()

            def stop(self):
                self.beat.stop()
                self.it.stop()
                if self.key is not None:
                    self.it.setSource(core.QUrl())
                self.key = self.kind = self.path = self.image = self._to = None
                self.changed.emit()

            # -------------------------------------------------- what it hears
            def _status(self, status):
                if status in (mm.QMediaPlayer.LoadedMedia, mm.QMediaPlayer.BufferedMedia) \
                        and self._to is not None:
                    at, self._to = self._to, None
                    self.it.setPosition(int(at * 1000.0 / self._k()))
                elif status == mm.QMediaPlayer.EndOfMedia:
                    #  out of the player's own call before its file goes
                    core.QTimer.singleShot(0, self._ended)

            def _ended(self):
                if self.key is not None and self.it.mediaStatus() == mm.QMediaPlayer.EndOfMedia:
                    self.stop()

            def _moved(self, _ms):
                self.changed.emit()

            def _bad(self, *_a):
                said = self.it.errorString()
                if self.key is not None:
                    self.error = said or u"Не играет"
                    core.QTimer.singleShot(0, self.stop_bad)

            def stop_bad(self):
                error = self.error
                self.stop()
                self.error = error
                self.changed.emit()

            def _frame(self, frame):
                if self.kind == "video" and frame.isValid():
                    image = picture(frame)
                    if not image.isNull():
                        self.image = image
                        self.changed.emit()

        _CLASSES["player"] = Player
    return _CLASSES["player"]


def probe(path, then):
    """`then(image or None, seconds, (w, h) or None)` once: a video's picture a little way in."""
    core, mm = _qt()
    player = mm.QMediaPlayer()
    sink = mm.QVideoSink(player)
    held = {"done": False, "player": player, "sink": sink, "image": None, "at": 0}
    player.setVideoSink(sink)

    def over(*_a):
        if held.get("done", True):
            return
        held["done"] = True
        seconds = player.duration() / 1000.0
        image = held["image"]
        player.stop()
        core.QTimer.singleShot(0, lambda: (player.setSource(core.QUrl()), player.deleteLater(),
                                           held.clear()))
        then(image, seconds, (image.width(), image.height()) if image is not None else None)

    def frame(f):
        if held.get("done", True) or not f.isValid():
            return
        image = picture(f)
        if image.isNull():
            return
        held["image"] = image
        #  a first picture is often black: one a little further on is the video's face
        if f.startTime() >= min(500000, player.duration() * 200) or held["at"] > 30:
            over()
        held["at"] = held.get("at", 0) + 1

    def status(s):
        if s in (mm.QMediaPlayer.EndOfMedia, mm.QMediaPlayer.InvalidMedia):
            over()

    sink.videoFrameChanged.connect(frame)
    player.mediaStatusChanged.connect(status)
    player.errorOccurred.connect(over)
    core.QTimer.singleShot(int(PROBE_S * 1000), over)
    player.setSource(core.QUrl.fromLocalFile(path))
    player.play()
    return held
