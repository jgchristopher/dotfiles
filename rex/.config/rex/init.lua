-- Rex config, migrated from tmux (~/.config/tmux/tmux.conf) and Ghostty (~/.config/ghostty/config).

-- tmux: prefix ctrl+a ---------------------------------------------------------

-- send the prefix through to the program
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>a", "pane.send_key", { key = "ctrl+a" })

-- tabs, layout, reload
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>=", "pane.balance")
rex.bind("ctrl+a>r", "client.config.reload")

-- splits
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })

-- pane focus
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })

-- pane resize, one shot
rex.bind("ctrl+a>shift+h", "pane.resize", { amount = 10, direction = "left" })
rex.bind("ctrl+a>shift+j", "pane.resize", { amount = 10, direction = "down" })
rex.bind("ctrl+a>shift+k", "pane.resize", { amount = 10, direction = "up" })
rex.bind("ctrl+a>shift+l", "pane.resize", { amount = 10, direction = "right" })

-- pane resize, repeating (tmux bind -r): ctrl+a ctrl+r enters, enter or escape leaves
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/shift+h", "pane.resize", { amount = 10, direction = "left" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 10, direction = "down" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 10, direction = "up" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 10, direction = "right" })

-- Ghostty: prefix cmd+s -------------------------------------------------------

-- splits
rex.bind("cmd+s>\\", "pane.split", { direction = "right" })
rex.bind("cmd+s>-", "pane.split", { direction = "down" })

-- tabs
rex.bind("cmd+s>c", "client.tab.new")
rex.bind("cmd+s>shift+l", "client.tab.next")
rex.bind("cmd+s>shift+h", "client.tab.previous")
rex.bind("cmd+s>,", "client.tab.move", { direction = "backward" })
rex.bind("cmd+s>.", "client.tab.move", { direction = "forward" })

rex.bind("cmd+s>1", "client.tab.goto", { index = 1 })
rex.bind("cmd+s>2", "client.tab.goto", { index = 2 })
rex.bind("cmd+s>3", "client.tab.goto", { index = 3 })
rex.bind("cmd+s>4", "client.tab.goto", { index = 4 })
rex.bind("cmd+s>5", "client.tab.goto", { index = 5 })
rex.bind("cmd+s>6", "client.tab.goto", { index = 6 })
rex.bind("cmd+s>7", "client.tab.goto", { index = 7 })
rex.bind("cmd+s>8", "client.tab.goto", { index = 8 })
rex.bind("cmd+s>9", "client.tab.goto", { index = 9 })

-- pane focus
rex.bind("cmd+s>j", "pane.focus", { direction = "down" })
rex.bind("cmd+s>k", "pane.focus", { direction = "up" })
rex.bind("cmd+s>h", "pane.focus", { direction = "left" })
rex.bind("cmd+s>l", "pane.focus", { direction = "right" })

-- zoom and balance
rex.bind("cmd+s>z", "pane.zoom")
rex.bind("cmd+s>e", "pane.balance")
