-- noice.nvim: cmdline pinned to the bottom line, not a centered popup ->
-- Emacs' minibuffer lives at the bottom of the frame.
return {
  {
    "folke/noice.nvim",
    opts = {
      presets = { command_palette = false },
      cmdline = { view = "cmdline" },
      views = { cmdline_popup = { position = { row = "100%", col = "50%" } } },
    },
  },
}
