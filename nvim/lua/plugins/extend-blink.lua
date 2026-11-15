return {
  {
    "saghen/blink.cmp",
    opts = {
      -- Corfu-like completion feel (mirrors emacs/doom/+completion.el):
      -- ghost-text preview of the selected item, first item preselected
      -- without auto-inserting it, and a docs popup after a short delay.
      -- (corfu-history's "remember completion history" is blink's
      -- fuzzy.frecency, already on by default.)
      completion = {
        ghost_text = { enabled = true },
        list = { selection = { preselect = true, auto_insert = false } },
        documentation = { auto_show = true, auto_show_delay_ms = 250 },
      },
      -- Off by default in blink.cmp AND left commented out in LazyVim's
      -- own blink extra -- this is VSCode's "parameter hints auto-popup
      -- while typing a function call" (type `foo(` and it just appears),
      -- vs here needing a manual <c-k> press without this.
      signature = { enabled = true },
      sources = {
        -- Tabby plugs INTO blink (its own inlineCompletion LSP request,
        -- see config/tabby_blink.lua -- vim-tabby ships no native blink
        -- integration itself). cursortab stays OUT of blink entirely and
        -- renders its own independent overlay (blink.enabled=false in
        -- cursortab.lua) -- two deliberately separate flows, not merged
        -- into one surface.
        default = { "lsp", "path", "snippets", "buffer", "tabby" },
        per_filetype = {
          codecompanion = { "codecompanion" },
        },
        providers = {
          tabby = {
            module = "config.tabby_blink",
            name = "tabby",
            async = true,
            timeout_ms = 5000,
            score_offset = 50,
          },
          codecompanion = {
            name = "codecompanion",
            module = "codecompanion.providers.completion.blink",
            score_offset = 100,
            transform_items = function(_, items)
              -- Dynamically create a valid highlight group safely
              local palette = require("catppuccin.palettes").get_palette("mocha")
              if palette and palette.blue then
                vim.api.nvim_set_hl(0, "BlinkCmpKindCodeCompanion", { fg = palette.blue })
              end

              for _, item in ipairs(items) do
                item.kind_icon = "󰈸"
                item.kind_name = "CC"
                item.kind_hl = "BlinkCmpKindCodeCompanion" -- Pass the group NAME string
              end
              return items
            end,
          },
        },
      },
    },
  },
}
