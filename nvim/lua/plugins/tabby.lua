-- Tabby: inline AI completion from local tabbyml.service (self-hosted,
-- repo-indexed), same server Doom Emacs' tabby.el talks to.
-- Server-management functions below mirror Doom's +tabby-index-project/
-- +tabby-show-log/+tabby-reindex-now/+tabby-open-ui (config.el:432-499).

local function config_path()
  return vim.fn.expand("~/.config/tabbyml/config.toml")
end

local function show_log()
  Snacks.terminal.open(
    { "journalctl", "--user", "-u", "tabbyml.service", "-f", "-n", "30" },
    { win = { position = "bottom", height = 0.3 } }
  )
end

local function restart_and_show_log()
  vim.system({ "systemctl", "--user", "restart", "tabbyml.service" }, {}, function()
    vim.schedule(show_log)
  end)
end

local function reindex_now()
  vim.notify("Tabby: restarting server to trigger reindex...", vim.log.levels.INFO)
  restart_and_show_log()
end

local function index_project()
  local root = vim.fs.root(0, { ".git" }) or vim.uv.cwd()
  local name = vim.fs.basename(root)
  local git_url = "file://" .. root
  local path = config_path()

  if vim.fn.filereadable(path) == 0 then
    vim.notify("Tabby: " .. path .. " doesn't exist yet -- run tabby/tabby-install.sh first", vim.log.levels.ERROR)
    return
  end

  local content = table.concat(vim.fn.readfile(path), "\n")
  if content:find(git_url, 1, true) then
    vim.notify("Tabby: " .. name .. " is already registered", vim.log.levels.INFO)
    return
  end

  local entry = ('\n[[repositories]]\nname = "%s"\ngit_url = "%s"\n'):format(name, git_url)
  local f = io.open(path, "a")
  if not f then
    vim.notify("Tabby: could not open " .. path .. " for writing", vim.log.levels.ERROR)
    return
  end
  f:write(entry)
  f:close()

  vim.notify("Tabby: registered " .. name .. ", restarting server to index...", vim.log.levels.INFO)
  restart_and_show_log()
end

local function open_ui()
  vim.ui.open("http://localhost:8080")
end

local function tabby_menu()
  vim.ui.select({
    { label = "Index this project", action = index_project },
    { label = "Reindex now", action = reindex_now },
    { label = "Show log", action = show_log },
    { label = "Open web UI", action = open_ui },
  }, {
    prompt = "Tabby",
    format_item = function(item)
      return item.label
    end,
  }, function(choice)
    if choice then
      choice.action()
    end
  end)
end

return {
  {
    "TabbyML/vim-tabby",
    -- Skip entirely on machines without tabby-agent-lts installed. Native
    -- Windows is skipped too: the service management below is systemd-only.
    cond = function()
      if vim.fn.has("win32") == 1 then
        return false
      end
      return vim.fn.executable(vim.fn.expand("~/.local/bin/tabby-agent-lts")) == 1
    end,
    event = "InsertEnter",
    dependencies = { "neovim/nvim-lspconfig" },
    keys = {
      { "<leader>at", tabby_menu, desc = "Tabby menu" },
    },
    init = function()
      -- Node 22 via nvm, not bare npx tabby-agent (see tabby-agent-lts.sh).
      vim.g.tabby_agent_start_command = { vim.fn.expand("~/.local/bin/tabby-agent-lts"), "--stdio" }
      -- "manual" -- config/tabby_blink.lua queries the same LSP client
      -- directly and renders results through blink; auto here would fire
      -- vim-tabby's own native ghost-text overlay too, double-rendering
      -- the same suggestion. <A-e> still triggers that native overlay by
      -- hand if you ever want it outside blink.
      vim.g.tabby_inline_completion_trigger = "manual"
      vim.g.tabby_inline_completion_keybinding_accept = "<A-a>"
      vim.g.tabby_inline_completion_keybinding_trigger_or_dismiss = "<A-e>"
    end,
    -- vim-tabby's own lspconfig integration never actually attaches on
    -- this nvim-lspconfig version (missing autostart + filetypes="*" no
    -- longer treated as wildcard, see lspconfig/configs.lua:78 and
    -- manager.lua:235) -- start the client ourselves via vim.lsp.start(),
    -- reusing vim-tabby's own default_config so on_attach still fires.
    config = function()
      local function start(bufnr)
        bufnr = bufnr or vim.api.nvim_get_current_buf()
        if vim.bo[bufnr].buftype ~= "" then
          return
        end
        if vim.lsp.get_clients({ bufnr = bufnr, name = "tabby" })[1] then
          return
        end
        local ok, lspconfig = pcall(require, "lspconfig")
        local def = ok and lspconfig.tabby and lspconfig.tabby.config_def and lspconfig.tabby.config_def.default_config
        if not def then
          return
        end
        local bufname = vim.api.nvim_buf_get_name(bufnr)
        local root_dir = type(def.root_dir) == "function" and def.root_dir(bufname, bufnr) or def.root_dir
        -- Force utf-8 to match clangd's negotiated encoding -- without
        -- this, nvim defaults tabby's raw vim.lsp.start() client to
        -- utf-16, and a buffer with two attached clients on different
        -- offset_encodings throws the "multiple different client
        -- offset_encodings" warning on every position-based request.
        vim.lsp.start(
          vim.tbl_extend("force", def, { root_dir = root_dir or vim.uv.cwd(), offset_encoding = "utf-8" }),
          { bufnr = bufnr }
        )
      end
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("tabby_lsp_autostart", { clear = true }),
        pattern = "*",
        callback = function(args)
          start(args.buf)
        end,
      })
      start() -- also cover buffer already open when this lazy-loaded
    end,
  },
}
