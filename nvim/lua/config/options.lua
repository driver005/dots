-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Silence LSP file logging
vim.lsp.log.set_level("trace")

vim.filetype.add({ extension = { cppm = "cpp" } })

-- Bazel's "ERROR: file:line:col: message" doesn't match nvim's default
-- errorformat -- wrapped continuation lines and bazel's other bare ERROR:
-- messages were getting mis-parsed as their own bogus quickfix entries
-- (lnum=0, no real file), which crashed Trouble ("Invalid cursor line:
-- out of range") when it tried to jump to one. vim.opt:prepend/append
-- mis-escape %-G/%E here (confirmed live, throws E377) -- plain Lua
-- string concat avoids that. %-G%.%# at the end drops anything that
-- didn't match a real pattern instead of turning it into a garbage entry.
vim.o.errorformat = "%EERROR: %f:%l:%c: %m," .. vim.o.errorformat .. ",%-G%.%#"

-- Bigger recentf/savehist, like Emacs' larger recentf-max-saved-items/history
vim.opt.shada = "!,'1000,<100,s10,h"
vim.opt.history = 1000

-- Load API keys / secrets from ~/.bashrc.secrets into the environment so
-- plugins that read env vars (minuet/Codestral, etc.) work no matter how
-- nvim was launched (kitty, tmux dev session, bash -c ...).
do
  local secrets = vim.fn.expand("~/.bashrc.secrets")
  if vim.fn.filereadable(secrets) == 1 then
    for line in io.lines(secrets) do
      local key, val = line:match("^%s*export%s+([%w_]+)=(.+)$")
      if key and val then
        val = val:gsub('^"(.*)"$', "%1"):gsub("^'(.*)'$", "%1")
        if vim.env[key] == nil or vim.env[key] == "" then
          vim.env[key] = val
        end
      end
    end
  end
end
