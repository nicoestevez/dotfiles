-- Folke's swiss-army knife: many small QoL features in one plugin.
-- Only the pieces enabled below are active; everything else stays off.
return {
  "folke/snacks.nvim",
  priority = 1000, -- some features (bigfile) must hook in before other plugins
  lazy = false,
  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true }, -- disable heavy features on huge files
    quickfile = { enabled = true }, -- render the file before plugins load
    indent = { enabled = true }, -- indentation guides
    notifier = { enabled = true }, -- vim.notify with a nicer popup UI
    input = { enabled = true }, -- nicer vim.ui.input (e.g. LSP rename)
    explorer = { enabled = true }, -- sidebar file tree (replaces netrw for browsing)
    picker = {
      enabled = true, -- the explorer is built on top of the picker
      sources = {
        explorer = {
          -- Close the explorer when opening a file. Done via the jump
          -- action, NOT auto_close: auto_close fires on any focus change
          -- and leaves a half-closed picker that blocks reopening.
          jump = { close = true },
          hidden = true,
        },
      },
    },
    -- Inline image/PDF viewer. Needs a terminal with graphics support
    -- (kitty) plus ImageMagick for PDFs, SVGs and other conversions.
    image = { enabled = true },
    -- Toggleable terminal. State persists: hide it and the shell keeps running.
    terminal = {},
    lazygit = {
      config = {
        os = {
          editInTerminal = false,
          edit = [[nvim --server "$NVIM" --remote-send "q" && nvim --server "$NVIM" --remote {{filename}}]],
          editAtLine = [[nvim --server "$NVIM" --remote-send "q" && nvim --server "$NVIM" --remote {{filename}} && nvim --server "$NVIM" --remote-send ":{{line}}<CR>"]],
        },
      },
    },
  },
  keys = {
    -- Ctrl+/ toggles the terminal from normal mode and from inside it.
    -- Some terminal emulators send <c-_> for Ctrl+/, so both are mapped.
    { "<c-/>", function() Snacks.terminal() end, desc = "Toggle terminal", mode = { "n", "t" } },
    { "<c-_>", function() Snacks.terminal() end, desc = "Toggle terminal", mode = { "n", "t" } },
    { "<leader>tt", function() Snacks.terminal() end, desc = "Toggle terminal" },
    { "<leader>e", function() Snacks.explorer() end, desc = "Explorer" },
    { "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
    { "<leader>gf", function() Snacks.lazygit.log_file() end, desc = "Lazygit current file history" },
    { "<leader>gl", function() Snacks.lazygit.log() end, desc = "Lazygit log (cwd)" },
    { "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss notifications" },
  },
}
