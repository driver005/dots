-- Telescope: ivy theme everywhere -> bottom-anchored vertical list, like
-- the Vertico minibuffer.
return {
  {
    "nvim-telescope/telescope.nvim",
    opts = function(_, opts)
      local ivy = require("telescope.themes").get_ivy()
      ivy.theme = nil
      opts.defaults = vim.tbl_deep_extend("force", opts.defaults or {}, ivy)

      -- <C-j>/<C-k> move the selected entry (up/down the results list is
      -- already how you'd scroll a normal list, and arrows/j-k already
      -- scroll the preview) -- <C-h>/<C-l> still scroll the preview
      -- left/right, for wide content. Replaces telescope's own split
      -- scheme (<C-u>/<C-d>/<C-f>/<C-k>, the last of which meant "scroll
      -- right" -- left alone, so it stays a harmless alias for <C-l> now).
      local actions = require("telescope.actions")
      local nav_keys = {
        ["<C-h>"] = actions.preview_scrolling_left,
        ["<C-j>"] = actions.move_selection_next,
        ["<C-k>"] = actions.move_selection_previous,
        ["<C-l>"] = actions.preview_scrolling_right,
      }
      opts.defaults.mappings = opts.defaults.mappings or {}
      opts.defaults.mappings.i = vim.tbl_deep_extend("force", opts.defaults.mappings.i or {}, nav_keys)
      opts.defaults.mappings.n = vim.tbl_deep_extend("force", opts.defaults.mappings.n or {}, nav_keys)

      return opts
    end,
  },
}
