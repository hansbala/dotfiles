-- Genie config: ~/.config/genie/init.lua
-- Everything is optional; delete a line to get its default.
-- "Reload Genie Config" (search for it, or use the menu bar icon) applies changes.

local genie = require("genie")

genie.setup {
  -- Toggle the launcher. Examples: "cmd+space", "alt+space", "ctrl+shift+k".
  hotkey = "cmd+space",

  -- Show the lamp icon in the menu bar. Genie never shows a Dock icon.
  menubar = true,

  -- Start Genie when you log in.
  launch_at_login = true,

  max_results = 8,

  history = {
    enabled = false,
    restore_within = 0,
  },

  apps = {
    -- Extra folders to search for .app bundles.
    dirs = {},
  },

  -- Files and folders, from Spotlight's index. ↩ opens (folders open in Finder),
  -- ⌘↩ reveals in Finder, double-tap ⇧ previews with Quick Look.
  files = {
    enabled = true,
    dirs = { "~" },
    -- Folder or file names to leave out anywhere in a path. Hidden folders, ~/Library,
    -- node_modules, target, build, dist, Pods and DerivedData are always left out.
    exclude = {},
    max_results = 5,
  },

  -- Emoji picker: ":" in Genie, or ⌃⌘Space (instead of macOS's Emoji & Symbols viewer).
  emoji = {
    hotkey = "ctrl+cmd+space",
  },

  -- Window management: only these three shortcuts (from my Rectangle setup). Pressing a half
  -- again cycles its width ½ → ⅔ → ⅓. Other commands are searchable ("Center", ...).
  windows = {
    enabled = true,
    default_hotkeys = false,
    hotkeys = {
      left_half = "alt+cmd+left",
      right_half = "alt+cmd+right",
      maximize = "alt+cmd+f",
    },
  },

  -- Search engines. Each keyword is also a prefix: type "g" and a space to enter Google mode,
  -- then everything you type searches Google. Backspace on an empty query or Esc leaves it.
  web = {
    -- Keyword of the engine for the "Search … for" row under every query.
    default = "g",
    -- Built in: g (Google), ddg, gh (GitHub), yt, w (Wikipedia), maps.
    builtin_engines = true,
    -- Add your own prefixes. %s is replaced with the search terms.
    engines = {
      rs = { name = "docs.rs", url = "https://docs.rs/releases/search?query=%s" },
      npm = { name = "npm", url = "https://www.npmjs.com/search?q=%s" },
    },
  },
}
