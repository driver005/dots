return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = function()
    return {
      options = {
        section_separators = { left = "", right = "" },
        component_separators = { left = "|", right = "|" },
      },
      sections = {
        lualine_b = { "branch", "diff" },
        lualine_x = {
          -- stylua: ignore
          {
            function() return require("noice").api.status.command.get() end,
            cond = function() return package.loaded["noice"] and require("noice").api.status.command.has() end,
            color = function() return { fg = Snacks.util.color("Statement") } end,
          },
          -- stylua: ignore
          {
            function() return require("noice").api.status.mode.get() end,
            cond = function() return package.loaded["noice"] and require("noice").api.status.mode.has() end,
            color = function() return { fg = Snacks.util.color("Constant") } end,
          },
          -- stylua: ignore
          {
            function() return "  " .. require("dap").status() end,
            cond = function() return package.loaded["dap"] and require("dap").status() ~= "" end,
            color = function() return { fg = Snacks.util.color("Debug") } end,
          },
          -- stylua: ignore
          {
            require("lazy.status").updates,
            cond = require("lazy.status").has_updates,
            color = function() return { fg = Snacks.util.color("Special") } end,
          },
          -- Distinct icons: Tabby (plugs into blink, config/tabby_blink.lua)
          -- vs cursortab (independent overlay, blink.enabled=false).
          -- stylua: ignore
          {
            function() return "" end,
            cond = function()
              return vim.tbl_contains(vim.tbl_map(function(c) return c.name end, vim.lsp.get_clients({ bufnr = 0 })), "tabby")
            end,
            color = function() return { fg = Snacks.util.color("Function") } end,
          },
          -- stylua: ignore
          {
            function() return "󰌒" end,
            cond = function() return package.loaded["cursortab"] ~= nil end,
            color = function() return { fg = Snacks.util.color("Special") } end,
          },
        },
        lualine_y = {}, -- removes cursor location
        lualine_z = {}, -- removes time
      },
    }
  end,
}
