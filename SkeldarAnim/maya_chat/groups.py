"""People and groups (2026-12-26): the group's page (picture, name, about, rights, invitation, members),
the status in Settings, an invitation's card, who has read. The rules are people.py's; the window
(window.py) holds the panels.
"""
import maya_hubqt as hubqt
import maya_hubstyle as hubstyle

from . import look, people


def _w():
    from . import window
    return window


def _saved_button(win, name, tip):
    return _w()._button("", None, "check", name, win.scale, tip)


# ------------------------------------------------------------------ the group's page

def build_members(win):
    W = _w()
    q = W._q()
    w = q.QtWidgets
    px = win.px
    page, lay = win._pane_box("Группа", "skeldarChatMembersPane")
    win.members_line = W._label("", "status", "skeldarChatMembersLine", wrap=True)
    lay.addWidget(win.members_line)
    win.members_body = w.QWidget()
    win.members_body.setObjectName("skeldarChatMembersBody")
    col = w.QVBoxLayout(win.members_body)
    col.setContentsMargins(0, 0, px(4), 0)
    col.setSpacing(px(8))

    top = w.QHBoxLayout()
    top.setSpacing(px(12))
    win.group_avatar = W.avatar_widget_class()(win, {}, px(64), False)
    win.group_avatar.setObjectName("skeldarChatGroupAvatar")
    win.group_avatar.clickable = False
    top.addWidget(win.group_avatar, 0, q.QtCore.Qt.AlignTop)
    fields = w.QVBoxLayout()
    fields.setSpacing(px(5))
    row = w.QHBoxLayout()
    win.chat_name_field = w.QLineEdit()
    win.chat_name_field.setObjectName("skeldarChatRenameField")
    win.chat_name_field.setPlaceholderText(u"Название группы")
    win.chat_name_field.setMaxLength(60)
    win.chat_name_field.returnPressed.connect(win.rename_chat)
    row.addWidget(win.chat_name_field, 1)
    win.chat_rename = _saved_button(win, "skeldarChatRename", u"Сохранить название (Enter)")
    win.chat_rename.clicked.connect(lambda *_a: win.rename_chat())
    row.addWidget(win.chat_rename)
    fields.addLayout(row)
    row = w.QHBoxLayout()
    win.about_field = w.QLineEdit()
    win.about_field.setObjectName("skeldarChatAboutField")
    win.about_field.setPlaceholderText(u"Описание")
    win.about_field.setMaxLength(people.ABOUT_MAX)
    win.about_field.returnPressed.connect(lambda: save_about(win))
    row.addWidget(win.about_field, 1)
    win.about_save = _saved_button(win, "skeldarChatAboutSave", u"Сохранить описание (Enter)")
    win.about_save.clicked.connect(lambda *_a: save_about(win))
    row.addWidget(win.about_save)
    fields.addLayout(row)
    win.group_picture = W._button(u"Картинка группы…", None, "photo", "skeldarChatGroupPicture", win.scale,
                                  u"PNG или JPG: обрежется в квадрат по центру")
    win.group_picture.clicked.connect(lambda *_a: choose_picture(win))
    row = w.QHBoxLayout()
    row.addWidget(win.group_picture)
    row.addStretch(1)
    fields.addLayout(row)
    top.addLayout(fields, 1)
    col.addLayout(top)

    win.rights_box = w.QWidget()
    box = w.QVBoxLayout(win.rights_box)
    box.setContentsMargins(0, 0, 0, 0)
    box.setSpacing(px(4))
    box.addWidget(W._label(u"Что могут участники", "heading"))
    win.right_boxes = {}
    for key, label in people.RIGHT_LABELS:
        b = w.QCheckBox(label)
        b.setObjectName("skeldarChatRight_" + key)
        b.setToolTip(u"Владелец и админы могут всегда")
        b.toggled.connect(lambda on, k=key: set_right(win, k, on))
        box.addWidget(b)
        win.right_boxes[key] = b
    col.addWidget(win.rights_box)

    win.invite_box = w.QWidget()
    box = w.QVBoxLayout(win.invite_box)
    box.setContentsMargins(0, 0, 0, 0)
    box.setSpacing(px(5))
    box.addWidget(W._label(u"Приглашение", "heading"))
    row = w.QHBoxLayout()
    copy = W._button(u"Скопировать ссылку", "primary", "link", "skeldarChatInviteCopy", win.scale,
                     u"Вставьте её в любой чат: кто нажмёт, вступит в группу")
    copy.clicked.connect(lambda *_a: copy_invite(win))
    row.addWidget(copy)
    fresh = W._button(u"Новая ссылка", None, "refresh", "skeldarChatInviteNew", win.scale,
                      u"Прежняя ссылка перестанет действовать")
    fresh.clicked.connect(lambda *_a: copy_invite(win, True))
    row.addWidget(fresh)
    row.addStretch(1)
    box.addLayout(row)
    col.addWidget(win.invite_box)

    win.members_rows = w.QVBoxLayout()
    win.members_rows.setSpacing(px(3))
    col.addLayout(win.members_rows)
    col.addStretch(1)
    lay.addWidget(win._scroll(win.members_body, "skeldarChatMembersArea"), 1)
    return page


def fill_members(win):
    W = _w()
    win._clear(win.members_rows)
    c = win.session.state.chats.get(win.chat) or {}
    me = win.me_id()
    info, lead = people.can(c, me, "info"), people.leads(c, me)
    win.group_avatar.set_user(look.chat_face(c, me), dot=False)
    for field, key in ((win.chat_name_field, "name"), (win.about_field, "about")):
        #  what is being typed is not taken away by what comes meanwhile
        if not (field.hasFocus() and field.isModified()):
            if field.text() != (c.get(key) or ""):
                field.setText(c.get(key) or "")
            field.setModified(False)
        field.setReadOnly(not info)
    win.about_field.setVisible(info or bool(c.get("about")))
    for b in (win.chat_rename, win.about_save, win.group_picture):
        b.setVisible(info)
    win.rights_box.setVisible(lead)
    for key, b in win.right_boxes.items():
        b.blockSignals(True)
        b.setChecked(bool(dict(people.RIGHTS, **(c.get("rights") or {})).get(key)))
        b.blockSignals(False)
    adds = people.can(c, me, "add")
    win.invite_box.setVisible(adds)
    win.members_rows.addWidget(W._label(people.people_text(len(c.get("members") or ())), "heading"))
    for u in people.members_first(c, look.display_name):
        uid = u.get("id")
        buttons = []
        rows = member_rows(win, c, u)
        if uid == me:
            buttons.append((u"Выйти", "danger", lambda uid=uid: win.remove_member(uid)))
        elif rows:
            buttons.append((u"⋯", None, lambda r=rows: member_menu(win, r)))
        win.members_rows.addWidget(win._person_row(u, buttons, people.role_text(c, uid)))
    if adds:
        ids = set(m.get("id") for m in c.get("members") or ())
        more = [u for u in look.everybody(getattr(win.session.state, "people", []), me) if u["id"] not in ids]
        if more:
            win.members_rows.addWidget(W._label(u"Добавить", "heading"))
        for u in more:
            win.members_rows.addWidget(win._person_row(
                u, [(u"Добавить", "primary", lambda uid=u["id"]: win.add_member(uid))]))


def member_rows(win, c, u):
    """What I may do with a member: [(label, fn, enabled, tip)]."""
    me, uid = win.me_id(), u.get("id")
    if uid == me:
        return []
    rows = []
    if people.is_owner(c, me):
        on = people.leads(c, uid)
        rows.append((u"Снять с админов" if on else u"Сделать админом", lambda: set_admin(win, uid, not on), True,
                     u"" if on else u"Пишет, закрепляет, добавляет и удаляет людей, удаляет чужие сообщения"))
        rows.append((u"Передать группу", lambda: ask_give(win, u), True, u"Владельцем станет этот человек, вы останетесь админом"))
    if people.can_remove(c, me, uid):
        rows.append((u"Удалить из группы", lambda: win.remove_member(uid), True, ""))
    return rows


def member_menu(win, rows):
    from . import several
    return several.menu(win, rows, win._point())


def ask_give(win, u):
    from . import several
    return several.menu(win, [(u"Передать группу: %s" % look.display_name(u), lambda: give(win, u.get("id")), True, ""),
                              (u"Отмена", lambda: None, True, "")], win._point())


def _change(win, fn):
    """A press on the group whose answer is the group itself, shown at once."""
    raw = win._call(fn, win.members_line)
    if raw is not None:
        win.session.take_chat(raw)
        win.refresh()
    return raw


def give(win, uid):
    return _change(win, lambda: win.session.api.patch_chat(win.chat, admin=uid))


def set_admin(win, uid, on):
    return _change(win, lambda: win.session.api.set_admin(win.chat, uid, on))


def set_right(win, key, on):
    if _change(win, lambda: win.session.api.patch_chat(win.chat, rights={key: bool(on)})) is None:
        said = win.members_line.text()
        win.refresh()                       # the box back to what stands
        win.say(said, win.members_line)


def save_about(win):
    win.about_field.setModified(False)
    return _change(win, lambda: win.session.api.patch_chat(win.chat, about=win.about_field.text().strip()))


def choose_picture(win):
    q = _w()._q()
    path, _filter = q.QtWidgets.QFileDialog.getOpenFileName(
        win.root, u"Картинка группы", "", u"Картинки (*.png *.jpg *.jpeg *.bmp *.webp)")
    if path:
        return set_picture(win, path)


def set_picture(win, path):
    from . import avatars
    try:
        data = avatars.prepare(path)
    except Exception as exc:                                 # noqa: BLE001
        win.say(str(exc), win.members_line)
        return None
    raw = _change(win, lambda: win.session.api.put_chat_avatar(win.chat, data))
    if raw and win.avatars is not None and raw.get("avatar_v"):
        win.avatars.put(win.chat, raw["avatar_v"], data)
        win.refresh()
    return raw


def copy_invite(win, new=False):
    raw = win._call(lambda: win.session.api.invite(win.chat, new), win.members_line)
    if raw and raw.get("code"):
        win.copy_text(people.invite_link(win.session.server, raw["code"]))
        win.say(u"Новая ссылка скопирована, прежняя больше не действует" if new else u"Ссылка скопирована",
                win.members_line)


# ------------------------------------------------------------------ an invitation pressed

def open_invite(win, code):
    """The group an invitation leads to: into it if I am in it, else its card with «Вступить»."""
    raw = win._call(lambda: win.session.api.invited(code), win.line)
    if not raw:
        return None
    if raw.get("member"):
        win.open_chat(raw["chat"])
        return None
    W = _w()
    q = W._q()
    w, Qt = q.QtWidgets, q.QtCore.Qt
    px = win.px
    panel = w.QFrame(win.root, Qt.Popup)
    panel.setObjectName("skeldarChatPart")
    panel.setAttribute(Qt.WA_DeleteOnClose, True)
    panel.setMinimumWidth(px(260))
    lay = w.QVBoxLayout(panel)
    lay.setContentsMargins(px(14), px(12), px(14), px(12))
    lay.setSpacing(px(6))
    title = W._label(raw.get("name") or u"Группа", None, "skeldarChatInviteName")
    title.setFont(W._font(title.font(), px(14), True))
    lay.addWidget(title)
    lay.addWidget(W._label(u"Приглашение в группу · " + people.people_text(int(raw.get("people") or 0)), "note"))
    if raw.get("about"):
        lay.addWidget(W._label(raw["about"], None, wrap=True))

    def go(*_a):
        panel.close()
        join(win, code)

    enter = W._button(u"Вступить", "primary", "users", "skeldarChatInviteJoin", win.scale)
    enter.clicked.connect(go)
    lay.addWidget(enter)
    panel.setStyleSheet("#skeldarChatPart {{ background: {0}; border: 1px solid {1}; }}"
                        " #skeldarChatPart QLabel {{ color: {2}; }}".format(
                            hubstyle.TOKENS["panel"], hubstyle.TOKENS["line"], hubstyle.TOKENS["text"]))
    panel.adjustSize()
    point = win._point()
    x, y = W.clamp_into(point.x(), point.y(), panel.width(), panel.height(), W._screen_area((point.x(), point.y())))
    panel.move(int(x), int(y))
    panel.show()
    win._part = panel
    return panel


def join(win, code):
    raw = win._call(lambda: win.session.api.join(code), win.line)
    if raw:
        win.session.take_chat(raw)
        win.open_chat(raw["id"])
        win.load_history()
    return raw


# ------------------------------------------------------------------ who has read

def show_readers(win, message):
    raw = win._call(lambda: win.session.api.readers(win.chat, message["id"]), win.line)
    if raw is None:
        return None
    from . import several
    c = win.session.state.chats.get(win.chat) or {}
    now = _w()._now_ms()
    read, rest = people.readers_rows(c, raw.get("readers"), message.get("from_id"), look.display_name,
                                     lambda at: look.when_read(at, now))
    rows = [(name + (u"   " + at if at else ""), lambda: None, True, u"" if at else u"Когда - уже не известно")
            for name, at in read]
    if rest:
        if rows:
            rows.append(None)
        rows += [(name + u"   не прочитано", lambda: None, False, "") for name in rest]
    return several.menu(win, rows or [(u"Больше никого в чате нет", lambda: None, False, "")],
                        getattr(win, "_menu_at", None) or win._point())


# ------------------------------------------------------------------ my status (Settings)

def build_status(win, lay):
    W = _w()
    q = W._q()
    w = q.QtWidgets
    px = win.px
    lay.addWidget(W._label(u"Статус - виден всем рядом с именем", "label"))
    row = w.QHBoxLayout()
    row.setSpacing(px(5))
    win.status_emoji = W._button(u"🙂", None, None, "skeldarChatStatusEmoji", win.scale, u"Эмоджи статуса")
    win.status_emoji.setFixedWidth(px(34))
    win.status_emoji.clicked.connect(lambda *_a: pick_status_emoji(win))
    row.addWidget(win.status_emoji)
    win.status_field = w.QLineEdit()
    win.status_field.setObjectName("skeldarChatStatusField")
    win.status_field.setPlaceholderText(u"Чем вы заняты")
    win.status_field.setMaxLength(people.STATUS_MAX)
    win.status_field.returnPressed.connect(lambda: save_status(win))
    row.addWidget(win.status_field, 1)
    win.status_for = w.QComboBox()
    win.status_for.setObjectName("skeldarChatStatusFor")
    for _value, label in people.LASTING:
        win.status_for.addItem(label)
    row.addWidget(win.status_for)
    save = _saved_button(win, "skeldarChatStatusSave", u"Поставить (Enter)")
    save.clicked.connect(lambda *_a: save_status(win))
    row.addWidget(save)
    win.status_off = W._button("", None, "x", "skeldarChatStatusOff", win.scale, u"Снять статус")
    win.status_off.clicked.connect(lambda *_a: put_status(win, None))
    row.addWidget(win.status_off)
    lay.addLayout(row)
    ready = w.QHBoxLayout()
    ready.setSpacing(px(4))
    for emoji, text in people.READY:
        b = W._button(emoji, "tool", None, None, win.scale, text)
        b.clicked.connect(lambda *_a, e=emoji, t=text: ready_status(win, e, t))
        ready.addWidget(b)
    ready.addStretch(1)
    lay.addLayout(ready)
    win.status_picked = ""


def fill_status(win):
    s = people.status_of(win.session.state.me)
    win.status_off.setVisible(bool(s))
    if win.status_field.isModified() or win.status_field.hasFocus():
        return
    win.status_field.setText((s or {}).get("text") or "")
    _emoji(win, (s or {}).get("emoji") or "")


def _emoji(win, e):
    win.status_picked = e
    win.status_emoji.setText(e or u"🙂")


def pick_status_emoji(win):
    b = win.status_emoji
    at = b.mapToGlobal(b.rect().bottomLeft())
    def picked(e):
        win.status_field.setModified(True)      # the pick waits for the check
        _emoji(win, e)
    return win.pick_emoji(at=(at.x(), at.y()), into=picked)


def ready_status(win, emoji, text):
    win.status_field.setText(text)
    _emoji(win, emoji)
    return save_status(win)


def save_status(win):
    lasting = people.LASTING[max(0, win.status_for.currentIndex())][0]
    text = win.status_field.text().strip()
    if not text and not win.status_picked:
        return put_status(win, None)
    return put_status(win, {"emoji": win.status_picked, "text": text, "until": people.until_of(lasting)})


def put_status(win, status):
    me = win._call(lambda: win.session.set_status(status), win.settings_line)
    if me is not None:
        win.status_field.setModified(False)
        win.status_field.clearFocus()
        win.say(u"Статус поставлен" if status else u"Статус снят", win.settings_line)
        win.refresh()
    return me
