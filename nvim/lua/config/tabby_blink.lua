-- Custom blink.cmp source for vim-tabby -- vim-tabby ships no blink
-- integration of its own (unlike cursortab, which has a native
-- cursortab.blink module), so this drives its already-running "tabby" LSP
-- client (started in plugins/tabby.lua) directly via the LSP 3.18
-- textDocument/inlineCompletion method, independent of vim-tabby's own
-- ghost-text pipeline (plugins/tabby.lua sets trigger="manual" so that
-- pipeline never auto-fires and double-renders the same suggestion).
--
-- Real response shape confirmed live against tabby-agent-lts:
-- result = { isIncomplete, items = { { insertText, range, data } } } --
-- so items carry a proper LSP Range, passed through as textEdit for
-- accurate multi-line placement instead of relying on blink's prefix-word
-- insertText heuristic.
local M = {}

if vim.tbl_isempty(vim.api.nvim_get_hl(0, { name = "BlinkCmpKindTabby" })) then
  vim.api.nvim_set_hl(0, "BlinkCmpKindTabby", { link = "BlinkCmpItemKind" })
end

local empty_response = { items = {}, is_incomplete_forward = false, is_incomplete_backward = false }

function M.new()
  return setmetatable({}, { __index = M })
end

function M:enabled()
  return vim.lsp.get_clients({ bufnr = 0, name = "tabby" })[1] ~= nil
end

function M:get_completions(_, callback)
  local client = vim.lsp.get_clients({ bufnr = 0, name = "tabby" })[1]
  if not client then
    callback(empty_response)
    return
  end

  local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
  params.context = { triggerKind = 2 } -- Automatic

  local _, request_id = client:request("textDocument/inlineCompletion", params, function(err, result)
    if err or not result or not result.items then
      callback(empty_response)
      return
    end

    local items = {}
    for _, it in ipairs(result.items) do
      if type(it.insertText) == "string" and it.insertText ~= "" then
        local first_line = it.insertText:match("^[^\n]*")
        table.insert(items, {
          label = first_line .. (it.insertText:find("\n") and " …" or ""),
          insertText = it.insertText,
          textEdit = it.range and { newText = it.insertText, range = it.range } or nil,
          kind = require("blink.cmp.types").CompletionItemKind.Text,
          kind_icon = "",
          kind_name = "Tabby",
          kind_hl = "BlinkCmpKindTabby",
        })
      end
    end
    callback({ items = items, is_incomplete_forward = false, is_incomplete_backward = false })
  end, 0)

  return function()
    if request_id then
      client:cancel_request(request_id)
    end
  end
end

return M
