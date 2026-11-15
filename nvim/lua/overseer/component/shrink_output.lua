return {
  desc = "Shrink the task output window after it opens",
  params = {
    height = { type = "integer", default = 12 },
  },
  constructor = function(params)
    return {
      on_start = function(_, task)
        local bufnr = task:get_bufnr()
        if not bufnr then
          return
        end
        for _, winid in ipairs(vim.api.nvim_list_wins()) do
          if vim.api.nvim_win_get_buf(winid) == bufnr then
            vim.api.nvim_win_set_height(winid, params.height)
          end
        end
      end,
    }
  end,
}
