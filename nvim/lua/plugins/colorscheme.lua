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
}
