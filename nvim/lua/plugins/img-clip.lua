-- Paste a clipboard screenshot straight into a CodeCompanion chat
-- (vision-capable adapters read it as image input). `filetypes.codecompanion`
-- below is CodeCompanion's own documented recipe (doc/installation.md),
-- not guesswork -- template/absolute-path/no-filename-prompt exactly as
-- they recommend it.
return {
  {
    "HakonHarnes/img-clip.nvim",
    event = "VeryLazy",
    opts = {
      filetypes = {
        codecompanion = {
          prompt_for_file_name = false,
          template = "[Image]($FILE_PATH)",
          use_absolute_path = true,
        },
      },
    },
    keys = {
      { "<leader>ip", "<cmd>PasteImage<cr>", desc = "Paste image from clipboard" },
    },
  },
}
