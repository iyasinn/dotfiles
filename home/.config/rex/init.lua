-- Rex configuration (~/.config/rex/init.lua)
-- Reload after edits: Cmd+Shift+R, Ctrl+a > r, or `rex config reload`

-- ── Cmd shortcuts (fast single-chord Mac bindings) ───────────────────────────
-- Unbind default splits (use Ctrl+a > \ and Ctrl+a > - instead)
rex.unbind("cmd+d")
rex.unbind("shift+cmd+d")

-- Panes
rex.bind("cmd+z", "pane.zoom")
rex.bind("shift+cmd+e", "pane.balance")

-- Tabs & app
rex.bind("cmd+[", "client.tab.previous")
rex.bind("cmd+]", "client.tab.next")
rex.bind("cmd+b", "client.sidebar.toggle")
rex.bind("shift+cmd+r", "client.config.reload")

-- ── Ctrl+a leader (WezTerm / tmux muscle memory) ─────────────────────────────
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Splits & panes
rex.bind("ctrl+a>\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>=", "pane.balance")
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>x", "pane.close")

rex.bind("ctrl+a>h", "pane.focus.left")
rex.bind("ctrl+a>j", "pane.focus.down")
rex.bind("ctrl+a>k", "pane.focus.up")
rex.bind("ctrl+a>l", "pane.focus.right")

rex.bind("ctrl+a>shift+h", "pane.resize", { direction = "left", amount = 5 })
rex.bind("ctrl+a>shift+j", "pane.resize", { direction = "down", amount = 5 })
rex.bind("ctrl+a>shift+k", "pane.resize", { direction = "up", amount = 5 })
rex.bind("ctrl+a>shift+l", "pane.resize", { direction = "right", amount = 5 })

-- Tabs, sessions & tools
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>,", "client.tab.rename")
for i = 1, 9 do
	rex.bind("ctrl+a>" .. i, "client.tab.goto", { index = i })
end

rex.bind("ctrl+a>s", "session.switch")
rex.bind("ctrl+a>[", "pane.copy_mode.enter")
-- rex.bind("cmd+", "pane.copy_mode.enter")

rex.bind("cmd+g", "pane.new_floating")
rex.bind("ctrl+a>r", "client.config.reload")

-- >>> leaf >>>
-- Managed by `leaf rex install`; `leaf rex uninstall` removes it.
-- plugin: f20f6874e5632524
dofile("/Users/iyasin/.config/rex/plugins/leaf/init.lua").setup({ bin = { "/opt/homebrew/bin/leaf" } })
-- open: document diff classic extensions:fd19da63781f056d
-- <<< leaf <<<
