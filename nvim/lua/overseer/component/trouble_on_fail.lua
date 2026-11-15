return {
  desc = "Open Trouble's qflist view when the task fails",
  constructor = function()
    return {
      on_complete = function(_, task, status)
        if status == require("overseer.constants").STATUS.FAILURE then
          vim.schedule(function()
            local bufnr = task:get_bufnr()
            if bufnr then
              for _, winid in ipairs(vim.api.nvim_list_wins()) do
                if vim.api.nvim_win_get_buf(winid) == bufnr then
                  vim.api.nvim_win_close(winid, false)
                end
              end
            end
            local ok, trouble = pcall(require, "trouble")
            if ok then
              trouble.open("qflist")
            end
          end)
        end
      end,
    }
  end,
}
