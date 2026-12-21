-- Colorscheme choice: inside Rex, a light/dark pair that follows the
-- background Rex reports; everywhere else, Catppuccin Frappe.
--
-- Neovim detects 'background' itself (OSC 11 at startup, and again on each
-- DEC 2031 theme notification). It stops for good once a script sets
-- 'background', so never set it here, and pick a pair whose schemes don't set
-- it either: Rose Pine's and Tokyonight's don't, Catppuccin's flavours
-- (catppuccin-latte, ...) and Dracula do, so those would switch at startup
-- only.
local M = {}

-- The Rex pair. Set it here and nowhere else.
local pair = { dark = "rose-pine-moon", light = "rose-pine-dawn" }
local fallback = "catppuccin-frappe"

local function in_rex()
  return vim.env.TERM_PROGRAM == "rex"
end

-- Temporary (#4 prototype, removed by #5): NVIM_REX_PAIR="dark,light"
-- overrides the pair for one session.
local function current_pair()
  local dark, light = (vim.env.NVIM_REX_PAIR or ""):match("^%s*([^,%s]+)%s*,%s*([^,%s]+)%s*$")
  if dark then
    return { dark = dark, light = light }
  end
  return pair
end

local function apply()
  vim.cmd.colorscheme(in_rex() and current_pair()[vim.o.background] or fallback)
end

-- LazyVim's `colorscheme` hook.
function M.setup()
  apply()
  if in_rex() then
    vim.api.nvim_create_autocmd("OptionSet", {
      group = vim.api.nvim_create_augroup("rex_theme", { clear = true }),
      pattern = "background",
      callback = apply,
    })
  end
end

return M
