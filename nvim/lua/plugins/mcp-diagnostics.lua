-- cond-gated on mcp-hub, same reasoning as mcphub.lua -- this one's worse
-- without it: its trigger is `event = "LspAttach"`, which fires on
-- basically every buffer, so it'd try and fail to set up mcphub-backed
-- diagnostics constantly instead of once.
local function has_mcp_hub()
  return vim.fn.executable("mcp-hub") == 1
end

return {
  {
    "georgeharker/mcp-diagnostics.nvim",
    cond = has_mcp_hub,
    dependencies = { "ravitemer/mcphub.nvim" },
    event = "LspAttach",
    config = function()
      require("mcp-diagnostics").setup({
        mode = "mcphub",
        max_diagnostics = 50,
        max_references = 20,
        show_source = true,
      })
    end,
  },
}
