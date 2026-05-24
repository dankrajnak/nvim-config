-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
--

local function mute_snacks_borders()
  vim.api.nvim_set_hl(0, "SnacksPickerInputBorder", {
    link = "WinSeparator",
  })
  vim.api.nvim_set_hl(0, "SnacksPickerInput", {
    link = "NonText",
  })

  --
  -- -- vim.api.nvim_set_hl(0, "SnacksPickerBorder", {
  --   fg = "#232333",
  --   bg = "#1e1e2e",
  -- })
  --
  -- vim.api.nvim_set_hl(0, "FloatBorder", {
  --   fg = "#232333",
  --   bg = "#1e1e2e",
  -- })
end

-- Treat `-` as a word character in web filetypes so that motions (w, e, b, *)
-- capture entire Tailwind classes like `bg-blue-500` as a single word.
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "javascriptreact", "typescriptreact", "html", "css" },
  callback = function()
    vim.opt_local.iskeyword:append "-"
  end,
})

-- Run once immediately
mute_snacks_borders()

-- Run again after colorscheme changes
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = mute_snacks_borders,
})

-- Run again after LazyVim/Snacks finishes loading
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = mute_snacks_borders,
})
