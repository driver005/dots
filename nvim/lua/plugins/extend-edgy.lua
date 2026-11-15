-- edgy.nvim: transient windows dock as a bottom popup, closed with q
-- (help/qf/Trouble/terminal/overseer/dap-repl/checkhealth/man), instant
-- (no animation), like Emacs' `:ui popup` module.
return {
  {
    "folke/edgy.nvim",
    opts = function(_, opts)
      opts.animate = opts.animate or {}
      opts.animate.enabled = false
      opts.close_when_all_hidden = true

      opts.bottom = opts.bottom or {}
      vim.list_extend(opts.bottom, {
        { ft = "snacks_terminal", size = { height = 0.3 }, title = "Terminal" },
        { ft = "OverseerList", size = { height = 0.3 }, title = "Overseer" },
        { ft = "dap-repl", size = { height = 0.3 }, title = "DAP REPL" },
        { ft = "dapui_console", size = { height = 0.3 }, title = "DAP Console" },
        { ft = "checkhealth", size = { height = 0.3 }, title = "Checkhealth" },
        { ft = "man", size = { height = 0.3 }, title = "Man" },
      })

      -- Everything edgy docks pops in at 0.3 height by default, matching Doom's
      -- popup module, unless a rule above (or LazyVim's own defaults) says otherwise.
      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        bottom = { size = 0.3 },
      })

      return opts
    end,
  },
}
