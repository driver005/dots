-- catppuccin latte (light) during the day, mocha (dark) at night -- driven
-- by clock time, all on nvim's own side. kitty itself never switches --
-- it's permanently Catppuccin Mocha (kitty/kitty.conf). Instead:
--   night: transparent_background on, showing kitty's black through.
--   day:   transparent_background off, solid latte -- opaque, doesn't
--          show kitty's (always-black) background at all.
-- See extend-catppuccin.lua for the transparent_background toggle, and
-- `background = { light = "latte", dark = "mocha" }`, which is what makes
-- catppuccin actually respect vim.o.background here.
-- Switch to disable day/night auto-switching and force dark (mocha)
-- always -- `:ToggleAutoTheme` flips it live. Set to false for now (forced
-- dark), per request.
vim.g.auto_theme = false

local function is_daytime()
  if not vim.g.auto_theme then
    return false
  end
  local hour = tonumber(os.date("%H"))
  return hour >= 7 and hour < 19
end

local function apply()
  vim.o.background = is_daytime() and "light" or "dark"
  -- Re-setup with the FULLY merged opts right before applying, every
  -- time: LazyVim's initial colorscheme() call happens early enough that
  -- catppuccin's own setup() runs with a stale/incomplete opts merge --
  -- extend-catppuccin.lua's transparent_background=true silently never
  -- took effect on Normal (confirmed live: Normal.bg stayed the solid
  -- #1e1e2e mocha base, not NONE, until re-setup with the same merged
  -- opts was forced here). Cheap and idempotent, so doing it
  -- unconditionally is simpler than chasing the exact load-order cause.
  local ok, opts = pcall(function() return require("lazyvim.util").opts("catppuccin") end)
  if ok then
    require("catppuccin").setup(opts)
  end
  vim.cmd.colorscheme("catppuccin")
end

-- Re-check periodically so a long-running session crosses the day/night
-- boundary on its own instead of staying stuck on whatever it started as.
local recheck_timer
local function start_recheck()
  if recheck_timer then
    return
  end
  recheck_timer = vim.uv.new_timer()
  local last = is_daytime()
  recheck_timer:start(
    30 * 60 * 1000,
    30 * 60 * 1000,
    vim.schedule_wrap(function()
      local now = is_daytime()
      if now ~= last then
        last = now
        apply()
      end
    end)
  )
end

vim.api.nvim_create_user_command("ToggleAutoTheme", function()
  vim.g.auto_theme = not vim.g.auto_theme
  apply()
  vim.notify("Auto day/night theme " .. (vim.g.auto_theme and "enabled" or "disabled (forced dark)"), vim.log.levels.INFO)
end, { desc = "Toggle day/night auto colorscheme switching" })

return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        apply()
        start_recheck()
      end,
    },
  },
}
