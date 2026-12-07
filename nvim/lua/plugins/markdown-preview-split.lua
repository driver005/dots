-- Markdown preview in a real split, not a browser tab. The obvious
-- options don't fit: iamcco/markdown-preview.nvim (LazyVim's markdown
-- extra, <leader>cp) only opens a browser; glow.nvim (the nvim wrapper
-- for charmbracelet/glow) is archived and floating-window-only, no split
-- support -- its own README now points people at render-markdown.nvim
-- instead, which decorates the SAME buffer in place, not a separate
-- split. A plain terminal split running `glow` does the job with zero
-- extra plugin.
local function preview_split()
  if vim.fn.executable("glow") == 0 then
    vim.notify("glow not found on PATH -- install it: pacman -S glow / winget install charmbracelet.glow", vim.log.levels.ERROR)
    return
  end
  vim.cmd("vsplit")
  vim.fn.jobstart({ "glow", "--pager", "--style", "auto", vim.fn.expand("%:p") }, { term = true })
  vim.cmd("startinsert")
end

return {
  {
    -- Piggybacking on markdown-preview.nvim's own lazy-load anchor
    -- (already declared by LazyVim's markdown extra) just to attach this
    -- keymap -- no dependency on that plugin's own functionality.
    "iamcco/markdown-preview.nvim",
    keys = {
      -- LazyVim's browser preview key, removed: <leader>fo opens any file now.
      { "<leader>cp", false, ft = "markdown" },
      { "<leader>cP", preview_split, ft = "markdown", desc = "Markdown Preview (split)" },
    },
  },
}
