-- Rex configuration migrated from tmux (2026-12-08).

-- ---------------------------------------------------------------------------
-- tmux (~/.tmux.conf): prefix ctrl+a
-- ---------------------------------------------------------------------------
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>o", "pane.focus_next")
rex.bind("ctrl+a>s", "session.switch")
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>x", "pane.close")
rex.bind("ctrl+a>shift+x", "client.tab.close")
rex.bind("ctrl+a>,", "client.tab.previous")
rex.bind("ctrl+a>.", "client.tab.next")
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+a>2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+a>3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+a>4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+a>5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+a>6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+a>7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+a>8", "client.tab.goto", { index = 8 })
rex.bind("ctrl+a>9", "client.tab.goto", { index = 9 })
rex.bind("ctrl+a>n", "client.tab.rename")
rex.bind("ctrl+a>shift+n", "session.rename")
rex.bind("ctrl+a>ctrl+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+a>ctrl+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+a>ctrl+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+a>ctrl+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- ---------------------------------------------------------------------------
-- scroll mode, entered with tmux's copy-mode key (prefix Esc); `c` enters copy mode
-- ---------------------------------------------------------------------------
rex.action{
  name  = "then_copy_mode",
  title = "Enter copy mode and leave the scroll mode",
  run   = function(ctx)
    rex.client.queue("pane.copy_mode.enter")
    rex.client.queue("client.mode.exit_all")
  end,
}
rex.mode("scroll", { exclusive = true })
rex.bind("ctrl+a>esc", "client.mode.enter", { name = "scroll" })
rex.bind("scroll/j", "client.scroll.lines", { count = 1 })
rex.bind("scroll/k", "client.scroll.lines", { count = -1 })
rex.bind("scroll/ctrl+e", "client.scroll.lines", { count = 1 })
rex.bind("scroll/ctrl+y", "client.scroll.lines", { count = -1 })
rex.bind("scroll/ctrl+b", "client.scroll.page_up")
rex.bind("scroll/ctrl+f", "client.scroll.page_down")
rex.bind("scroll/ctrl+u", "client.scroll.pages", { count = -0.5 })
rex.bind("scroll/ctrl+d", "client.scroll.pages", { count = 0.5 })
rex.bind("scroll/pageup", "client.scroll.page_up")
rex.bind("scroll/pagedown", "client.scroll.page_down")
rex.bind("scroll/g>g", "client.scroll.top")
rex.bind("scroll/shift+g", "client.scroll.bottom")
rex.bind("scroll/c", "then_copy_mode")
rex.bind("scroll/esc", "client.mode.exit_all")
rex.bind("scroll/q", "client.mode.exit_all")

rex.action{
  name  = "then_search",
  title = "Enter copy mode and start a search",
  args  = { direction = "string" },
  run   = function(ctx, args)
    rex.client.queue("pane.copy_mode.enter")
    rex.client.queue("pane.copy_mode.search", { direction = args.direction })
  end,
}
rex.bind("scroll//", "then_search", { direction = "forward" })
rex.bind("scroll/shift+/", "then_search", { direction = "backward" })

