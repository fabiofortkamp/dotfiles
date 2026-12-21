return {
  {
    "LazyVim/LazyVim",
    opts = {
      -- Catppuccin Frappe, or the Rex pair inside Rex (see config/rex_theme.lua)
      colorscheme = function()
        require("config.rex_theme").setup()
      end,
    },
  },
  -- Rose Pine, the Rex pair on trial (see config/rex_theme.lua)
  { "rose-pine/neovim", name = "rose-pine", lazy = true },
}
