return {
  {
    "NeogitOrg/neogit",
    cmd = "Neogit",
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Neogit" },
      {
        "<leader>gh",
        function()
          local root = vim.fs.root(0, { ".git" }) or vim.uv.cwd()
          vim.system({ "git", "checkout", "-" }, { cwd = root, text = true }, function(out)
            vim.schedule(function()
              if out.code == 0 then
                vim.notify("Back on " .. vim.trim(out.stderr or out.stdout or ""), vim.log.levels.INFO)
              else
                vim.notify("git checkout - failed: " .. (out.stderr or ""), vim.log.levels.ERROR)
              end
            end)
          end)
        end,
        desc = "Back to HEAD",
      },
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
    },
    opts = {
      integrations = {
        diffview = true,
      },
      kind = "tab",
      disable_commit_confirmation = true,
      signs = {
        section = { "▸", "▾" },
        item = { "▸", "▾" },
        hunk = { "", "" },
      },
    },
  },
}
