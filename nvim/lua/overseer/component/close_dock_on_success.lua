return {
  desc = "Close the task output window when the task succeeds",
  constructor = function()
    return {
      on_complete = function(_, task, status)
        if status == require("overseer.constants").STATUS.SUCCESS then
          vim.schedule(function()
            local bufnr = task:get_bufnr()
            if not bufnr then
              return
            end
            for _, winid in ipairs(vim.api.nvim_list_wins()) do
              if vim.api.nvim_win_get_buf(winid) == bufnr then
                vim.api.nvim_win_close(winid, false)
              end
            end
          end)
        end
      end,
    }
  end,
}
