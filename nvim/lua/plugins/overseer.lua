return {
  {
    "stevearc/overseer.nvim",
    keys = {
      {
        "<leader>or",
        function()
          local overseer = require("overseer")
          local tasks = overseer.list_tasks({ recent_first = true })
          if vim.tbl_isempty(tasks) then
            vim.cmd("OverseerRun")
          else
            tasks[1]:restart(true)
          end
        end,
        desc = "Re-run last task",
      },
    },
    opts = {
      component_aliases = {
        default = {
          "on_exit_set_status",
          "on_complete_notify",
          { "on_complete_dispose", require_view = { "SUCCESS", "FAILURE" } },
          { "open_output", on_start = "always", direction = "horizontal", focus = false },
          "shrink_output",
          "close_dock_on_success",
          { "on_output_quickfix", open = false, open_on_match = false, open_on_exit = "never" },
          "trouble_on_fail",
        },
      },
    },
    config = function(_, opts)
      require("overseer").setup(opts)

      local function makefile_path(dir)
        return vim.fs.find({ "GNUmakefile", "makefile", "Makefile" }, { upward = true, type = "file", path = dir })[1]
      end

      require("overseer").register_template({
        name = "make (any case)",
        cache_key = function(search_opts)
          return makefile_path(search_opts.dir)
        end,
        generator = function(search_opts, cb)
          if vim.fn.executable("make") == 0 then
            return cb({})
          end
          local makefile = makefile_path(search_opts.dir)
          if not makefile then
            return cb({})
          end
          local cwd = vim.fs.dirname(makefile)

          local ret = {}
          require("overseer").builtin.system(
            { "make", "-rRpq" },
            { cwd = cwd, text = true, env = { LANG = "C.UTF-8" } },
            vim.schedule_wrap(function(out)
              if out.code ~= 0 and out.code ~= 1 then
                return cb({})
              end
              local parsing = false
              local prev_line = ""
              for line in vim.gsplit(out.stdout, "\n") do
                if line:find("# Files") == 1 then
                  parsing = true
                elseif line:find("# Finished Make") == 1 then
                  break
                elseif parsing then
                  if line:match("^[^%.#%s]") and prev_line:find("# Not a target") ~= 1 then
                    local idx = line:find(":")
                    if idx then
                      local target = line:sub(1, idx - 1)
                      table.insert(ret, {
                        name = string.format("make %s", target),
                        builder = function()
                          return { cmd = { "make", target }, cwd = cwd }
                        end,
                      })
                    end
                  end
                end
                prev_line = line
              end
              cb(ret)
            end)
          )
        end,
      })
    end,
  },
}
