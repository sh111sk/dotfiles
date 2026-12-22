-- Migrated from tmux, Herdr, WezTerm and iTerm2

-- Theme: themes/kanagawa-wave (Ghostty theme 形式)
-- 取り込み: コマンドパレット「Import Theme File」で ~/.config/rex/themes/kanagawa-wave を指定する。
--   (Remote Control を有効にすれば: rex do client.theme.import path=$HOME/.config/rex/themes/kanagawa-wave)
-- テーマの選択状態は Rex.app の設定側に保存され、init.lua では管理できない。

-- tmux (prefix ctrl+w)
local PREFIX = "ctrl+w"

rex.bind(PREFIX .. ">" .. PREFIX, "pane.send_key", { key = PREFIX })
rex.bind(PREFIX .. ">j", "pane.focus", { direction = "down" })
rex.bind(PREFIX .. ">k", "pane.focus", { direction = "up" })
rex.bind(PREFIX .. ">l", "pane.focus", { direction = "right" })
rex.bind(PREFIX .. ">shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind(PREFIX .. ">shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind(PREFIX .. ">shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind(PREFIX .. ">ctrl+z", "pane.zoom")

-- tmux bind -r. ctrl+w>r went to WezTerm's reload, so no key enters this mode now.
rex.mode("repeat", { exclusive = true })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/ctrl+z", "pane.zoom")

-- Herdr (旧 prefix ctrl+q) は ctrl+w に統合。
-- ペイン移動 h/j/k/l と タブ移動 n/p は上記・下記の既存バインドで代替。
rex.bind("ctrl+shift+down", "session.next")
rex.bind("ctrl+shift+up", "session.previous")

-- WezTerm (leader ctrl+w)
rex.bind(PREFIX .. ">-", "pane.split", { direction = "down" })
rex.bind(PREFIX .. ">\\", "pane.split", { direction = "right" })
rex.bind(PREFIX .. ">r", "client.config.reload")
rex.bind(PREFIX .. ">w", "client.tab.close")
rex.bind(PREFIX .. ">z", "pane.zoom")

rex.bind("ctrl+shift+\\", "client.font.reset")
rex.bind("ctrl+shift+=", "client.font.increase")
rex.bind("ctrl+shift+-", "client.font.decrease")

rex.bind("ctrl+shift+t", "client.tab.new")
rex.bind("ctrl+shift+]", "client.tab.next")
rex.bind("ctrl+shift+[", "client.tab.previous")
rex.bind("ctrl+shift+1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+shift+2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+shift+3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+shift+4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+shift+5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+shift+6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+shift+7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+shift+8", "client.tab.goto", { index = 8 })
rex.bind("ctrl+pageup", "client.tab.previous")
rex.bind("ctrl+pagedown", "client.tab.next")
rex.bind("ctrl+shift+pageup", "client.tab.move", { direction = "backward" })
rex.bind("ctrl+shift+pagedown", "client.tab.move", { direction = "forward" })

rex.bind("ctrl+alt+shift+n", "client.window.new")
rex.bind("ctrl+shift+n", "session.new.on_host")
rex.bind("ctrl+shift+p", "client.palette.toggle")
rex.bind("ctrl+shift+f", "client.find.open")
rex.bind("shift+pageup", "client.scroll.pages", { count = -1 })
rex.bind("shift+pagedown", "client.scroll.pages", { count = 1 })
rex.bind("shift+enter", "pane.send_key", { key = "alt+enter" })

-- Hammerspoon の cmd2ctrl で Cmd は Ctrl として届く。
-- 素の ctrl+<文字> は端末の制御文字なので、Cmd 系は ctrl+shift+<文字> か ctrl+w プレフィックスに割り当てる。
rex.bind("ctrl+shift+c", "pane.copy")
rex.bind("ctrl+shift+v", "pane.paste")
rex.bind("ctrl+shift+a", "pane.select_all")
rex.bind("ctrl+shift+w", "client.tab.close")

rex.bind(PREFIX .. ">c", "client.tab.new")
rex.bind(PREFIX .. ">n", "client.tab.next")
rex.bind(PREFIX .. ">p", "client.tab.previous")
rex.bind(PREFIX .. ">shift+k", "session.switch")
rex.bind(PREFIX .. ">.", "client.sidebar.activity.by_priority")
rex.bind(PREFIX .. ">o", "client.sidebar.activity.by_session")
rex.bind(PREFIX .. ">,", "client.settings")
rex.bind(PREFIX .. ">h", "pane.focus", { direction = "left" })
rex.bind(PREFIX .. ">[", "pane.focus_previous")
rex.bind(PREFIX .. ">]", "pane.focus_next")

-- Rex の設定 UI で変更していたもの (shortcuts.json から移植)
-- 標準の alt+shift+cmd+矢印 / alt+cmd+enter / cmd+f は、cmd2ctrl で Cmd が Ctrl に変わるため届かない。
rex.bind("alt+shift+h", "pane.move.left")
rex.bind("alt+shift+l", "pane.move.right")
rex.bind("alt+shift+j", "pane.move.up")
rex.bind("alt+shift+k", "pane.move.down")
rex.bind("alt+shift+enter", "pane.float")
rex.bind("ctrl+n", "session.new")

-- iTerm2 (profile Keyboard Map, hex codes)
rex.bind("ctrl+-", "pane.send_key", { key = "ctrl+shift+-" })
rex.bind("ctrl+2", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+3", "pane.send_key", { key = "esc" })
rex.bind("ctrl+4", "pane.send_key", { key = "ctrl+\\" })
rex.bind("ctrl+5", "pane.send_key", { key = "ctrl+]" })
rex.bind("ctrl+6", "pane.send_key", { key = "ctrl+shift+6" })
rex.bind("ctrl+7", "pane.send_key", { key = "ctrl+shift+-" })
rex.bind("ctrl+8", "pane.send_key", { key = "backspace" })
