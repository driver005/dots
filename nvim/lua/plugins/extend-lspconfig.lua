return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- clangd lives at /usr/bin/clangd on the Linux install, but Windows
      -- ships it via LLVM/winget or Mason. Resolve PATH first, then Mason,
      -- then the old absolute path only on Unix.
      local is_windows = vim.fn.has("win32") == 1
      local clangd = vim.fn.exepath("clangd")
      if clangd == "" then
        local mason_clangd = vim.fn.stdpath("data")
          .. "/mason/bin/clangd"
          .. (is_windows and ".exe" or "")
        if vim.fn.executable(mason_clangd) == 1 then
          clangd = mason_clangd
        else
          clangd = is_windows and "clangd" or "/usr/bin/clangd"
        end
      end

      -- <leader>ca: auto-apply the code action immediately when exactly one
      -- is available, otherwise fall back to the normal picker.
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("doom_ux_code_action", { clear = true }),
        callback = function(ev)
          local function smart_code_action()
            local bufnr = ev.buf
            local win = vim.api.nvim_get_current_win()
            local cursor = vim.api.nvim_win_get_cursor(win) -- {row, col}, 1-indexed row
            local lnum = cursor[1] - 1                       -- 0-indexed

            -- Collect diagnostics on this line for the codeAction context
            local diags = vim.diagnostic.get(bufnr, { lnum = lnum })
            local lsp_diags = vim.tbl_map(function(d)
              return vim.diagnostic.toqflist({ d })[1] and d or d
            end, diags)

            local params = vim.lsp.util.make_range_params(win, "utf-8")
            params.context = {
              diagnostics = vim.tbl_map(function(d)
                return {
                  range = {
                    start = { line = d.lnum, character = d.col },
                    ["end"] = { line = d.end_lnum or d.lnum, character = d.end_col or d.col },
                  },
                  message = d.message,
                  severity = d.severity,
                  source = d.source,
                }
              end, lsp_diags),
              only = nil, -- all kinds
            }

            vim.lsp.buf_request_all(bufnr, "textDocument/codeAction", params, function(results)
              -- Flatten results from all clients into one list
              local actions = {}
              for _, res in pairs(results) do
                if res.result then
                  for _, a in ipairs(res.result) do
                    table.insert(actions, a)
                  end
                end
              end

              if vim.tbl_isempty(actions) then
                vim.notify("No code actions available", vim.log.levels.INFO)
                return
              end

              if #actions == 1 then
                -- Single action: apply immediately
                local action = actions[1]
                local client_id = (function()
                  for id, res in pairs(results) do
                    if res.result then
                      for _, a in ipairs(res.result) do
                        if a == action then return id end
                      end
                    end
                  end
                end)()
                local client = client_id and vim.lsp.get_client_by_id(client_id)
                if action.edit then
                  vim.lsp.util.apply_workspace_edit(action.edit, "utf-8")
                end
                if action.command then
                  local cmd = type(action.command) == "table" and action.command or action
                  if client then
                    client:exec_cmd(cmd, { bufnr = bufnr })
                  else
                    vim.lsp.buf.execute_command(cmd)
                  end
                end
                -- Some actions need a resolve step first
                if not action.edit and not action.command and client and client:supports_method("codeAction/resolve") then
                  client:request("codeAction/resolve", action, function(_, resolved)
                    if resolved then
                      if resolved.edit then
                        vim.lsp.util.apply_workspace_edit(resolved.edit, "utf-8")
                      end
                      if resolved.command then
                        client:exec_cmd(resolved.command, { bufnr = bufnr })
                      end
                    end
                  end, bufnr)
                end
              else
                -- Multiple actions: show normal picker
                vim.lsp.buf.code_action()
              end
            end)
          end

          vim.keymap.set(
            { "n", "x" },
            "<leader>ca",
            smart_code_action,
            { buffer = ev.buf, silent = true, desc = "Code Action (auto if single)" }
          )
        end,
      })

      -- Merge, not replace -- a plain `opts.servers = {...}` assignment
      -- here wipes LazyVim's own opts.servers["*"] entry (gd/gr/gD/gI/gy/
      -- gK/<leader>ca/etc, lazyvim/plugins/lsp/init.lua:68-101), since it's
      -- just another key in the same table this function receives.
      opts.servers = vim.tbl_deep_extend("force", opts.servers or {}, {
        css_variables = {
          filetypes = { "css", "scss", "less", "svelte" },
        },
        clangd = {
          cmd = {
            clangd,
            "--background-index",
            "--clang-tidy",
            -- Richer completion items (more detail per candidate, closer
            -- to what VSCode's clangd extension shows by default).
            "--completion-style=detailed",
            -- was =iwyu: auto-inserted a #include for any completed std
            -- symbol, wrong when the module is reached via `import std;`
            -- (C++23 modules) instead -- one clangd process serves the
            -- whole project (.cppm and .cpp alike, both filetype "cpp"),
            -- so this can't be scoped to .cppm only; off globally instead
            -- of fighting stray #includes alongside import std;.
            "--header-insertion=never",
          },
          filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
        },
        served = {
          -- Works perfectly out of the box with default settings!
          -- If you need specific init options down the road, they go here.
        },
        -- Grammar checking (Doom's active `grammar` module). Bundles
        -- LanguageTool internally, runs over plain LSP -- no separate
        -- server to stand up, installed via mason like any other server
        -- here. Scoped to prose-ish filetypes (same set LazyVim's own
        -- spell-check autocmd targets): grammar-checking code would be
        -- noise.
        ltex_plus = {
          filetypes = { "markdown", "gitcommit", "text", "org" },
          settings = {
            ltex = { language = "en-US" },
          },
        },
      })
      return opts
    end,
  },
}
