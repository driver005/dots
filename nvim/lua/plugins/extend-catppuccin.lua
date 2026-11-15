-- Transparent background so nvim shows the terminal (kitty) background --
-- but only at NIGHT (mocha). Daytime (latte) uses a solid background
-- instead: colorscheme.lua's apply() re-runs catppuccin.setup(opts) on
-- every day/night flip, so this being a function (re-evaluated each call,
-- reading vim.o.background fresh) is what makes it actually flip instead
-- of staying stuck on whatever it resolved to at startup.
--
-- background = {light=..., dark=...}: makes catppuccin follow
-- vim.o.background instead of always using one fixed flavour --
-- colorscheme.lua flips vim.o.background by time of day before applying.
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = function()
      local transparent = vim.o.background == "dark"
      return {
        transparent_background = transparent,
        -- transparent_background only clears Normal/NormalNC -- floating
        -- windows (NormalFloat) are a SEPARATE option that defaults off,
        -- falling back to a solid "mantle" shade instead of true black.
        -- Telescope's own background (TelescopeNormal) links straight to
        -- NormalFloat (catppuccin's telescope integration, confirmed in
        -- its source), same for LSP hover, which-key, snacks notify,
        -- CodeCompanion's chat float, and everything else float-based --
        -- this is what actually makes ALL of those black too, not just
        -- the main buffer, at night.
        float = {
          transparent = transparent,
        },
        background = {
          light = "latte",
          dark = "mocha",
        },
        -- Stock Cursor is a pastel accent (rosewater bg + near-base fg) --
        -- fine in mocha, way too low-contrast in latte (pastel block on an
        -- already-pale page). Solid inverted-foreground cursor instead:
        -- dark block, light text through it, high contrast in both
        -- flavours since it's derived from each flavour's own colors.
        custom_highlights = function(colors)
          return {
            Cursor = { bg = colors.text, fg = colors.base },
          }
        end,
      }
    end,
  },
}
