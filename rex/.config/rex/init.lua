local prefix = "[Backslash]"

-- Tabs (tmux windows)
rex.bind(prefix .. ">c", "client.tab.new")
rex.bind(prefix .. ">n", "client.tab.next")
rex.bind(prefix .. ">p", "client.tab.previous")
rex.action {
  name = "goto_session_tab",
  title = "Go to Tab in Current Session",
  args = { index = "integer" },
  run = function(ctx, args)
    if not ctx.session_id then return end
    -- Talk to the server that owns the session (ctx.server is set when it isn't
    -- the server running this action, e.g. a remote session viewed from the Mac).
    local srv = ctx.server and rex.server(ctx.server) or rex
    local view, err = srv.session.view { session_id = ctx.session_id }
    if not view then error(err, 0) end
    local tab = view.windows and view.windows[args.index]
    if not tab then return end
    -- Switch tabs server-side. session.select makes the app look the session up
    -- on its own server, which fails for remote sessions.
    local _, ferr = srv.session.focus_window { session_id = ctx.session_id, window_id = tab.window_id }
    if ferr then
      error(string.format("goto_session_tab: focus_window failed: %s (server=%s, session=%s, servers=%s)",
        tostring(ferr), tostring(ctx.server), ctx.session_id, table.concat(rex.servers(), ",")), 0)
    end
  end,
}

for index = 1, 9 do
  rex.bind(prefix .. ">" .. index, "goto_session_tab", { index = index })
end
rex.bind(prefix .. ">shift+7", "client.tab.close")
rex.bind(prefix .. ">,", "client.tab.rename")

-- Sessions (tmux sessions)
rex.bind(prefix .. ">s", "session.switch")
rex.bind(prefix .. ">shift+n", "session.new")
rex.bind(prefix .. ">shift+4", "session.rename")

-- Panes
rex.bind(prefix .. ">v", "pane.split", { direction = "right" })      -- side by side
rex.bind(prefix .. ">shift+'", "pane.split", { direction = "down" })  -- " stacked
-- Like tmux kill-pane: close a split, or close the tab if it's the last pane.
rex.bind(prefix .. ">x", "client.close")
rex.bind(prefix .. ">z", "pane.zoom")

-- Pane focus (vi keys and arrows)
rex.bind(prefix .. ">h", "pane.focus", { direction = "left" })
rex.bind(prefix .. ">j", "pane.focus", { direction = "down" })
rex.bind(prefix .. ">k", "pane.focus", { direction = "up" })
rex.bind(prefix .. ">l", "pane.focus", { direction = "right" })
rex.bind(prefix .. ">o", "pane.focus_next")
rex.bind(prefix .. ">left", "pane.focus", { direction = "left" })
rex.bind(prefix .. ">right", "pane.focus", { direction = "right" })
rex.bind(prefix .. ">up", "pane.focus", { direction = "up" })
rex.bind(prefix .. ">down", "pane.focus", { direction = "down" })

-- Pane resize (tmux uses prefix + Ctrl/Alt arrow)
rex.bind(prefix .. ">alt+left", "pane.resize", { direction = "left", amount = 5 })
rex.bind(prefix .. ">alt+right", "pane.resize", { direction = "right", amount = 5 })
rex.bind(prefix .. ">alt+up", "pane.resize", { direction = "up", amount = 5 })
rex.bind(prefix .. ">alt+down", "pane.resize", { direction = "down", amount = 5 })
rex.bind(prefix .. ">space", "pane.balance")

-- Misc
rex.bind(prefix .. ">shift+/", "client.palette.toggle") -- ? list actions
rex.bind(prefix .. ">[", "pane.copy_mode.enter")       -- vi-style scrollback (Enter or y copies)
rex.bind(prefix .. ">'", "client.sidebar.toggle")      -- Rex's counterpart to the tmux status bar
rex.bind(prefix .. ">r", "client.config.reload")
rex.bind(prefix .. ">" .. prefix, "pane.send_key", { key = [[\]] }) -- send literal backslash
