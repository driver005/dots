-- dressing.nvim: vim.ui.select uses the same ivy telescope layout as
-- everything else in this setup (see extend-telescope.lua).
return {
  {
    "stevearc/dressing.nvim",
    opts = function(_, opts)
      opts.select = vim.tbl_deep_extend("force", opts.select or {}, {
        backend = { "telescope", "builtin" },
        telescope = require("telescope.themes").get_ivy(),
      })
      return opts
    end,
  },
}
