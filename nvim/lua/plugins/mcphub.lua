-- cond-gated on mcp-hub actually being installed (its `build` step is
-- `npm install -g mcp-hub@latest`, opt-in, not every machine ran it).
-- `cond` fully skips the plugin, not just its loading trigger -- without
-- it, `auto_start = true` would fail the moment :MCPHub was invoked on a
-- machine without the binary.
local function has_mcp_hub()
  return vim.fn.executable("mcp-hub") == 1
end

return {
  {
    "ravitemer/mcphub.nvim",
    cond = has_mcp_hub,
    dependencies = { "nvim-lua/plenary.nvim" },
    build = "npm install -g mcp-hub@latest",
    lazy = true,
    cmd = "MCPHub",
    opts = {
      config = vim.fn.expand("~/.config/mcp/servers.json"),
      auto_start = true,
      port = 37373,
      log_level = "warn",
      on_ready = function()
        vim.notify("󰈸 MCP Hub ready", vim.log.levels.INFO)
      end,
    },
  },
}
