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
  local ok, palettes = pcall(require, "catppuccin.palettes")
  if not ok then return end
  local p = palettes.get_palette()
  vim.api.nvim_set_hl(0, "SnacksPickerInputBorder", { fg = p.base, bg = p.mantle })
end

-- Treat `-` as a word character in web filetypes so that motions (w, e, b, *)
-- capture entire Tailwind classes like `bg-blue-500` as a single word.
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "javascriptreact", "typescriptreact", "html", "css" },
  callback = function()
    vim.opt_local.iskeyword:append("-")
  end,
})

-- Open the dashboard when the last named buffer is closed.
-- Snacks.bufdelete creates a new listed-but-unnamed buffer as a placeholder
-- when closing the last buffer, so we filter on name ~= "" to exclude it.
vim.api.nvim_create_autocmd("BufDelete", {
  callback = function(args)
    -- skip while leetcode.nvim is taking over the window (it wipes the
    -- alpha buffer via :enew, which would otherwise race this and reopen
    -- Alpha right on top of the leetcode menu)
    if vim.g.leetcode_starting then return end

    local remaining = vim.tbl_filter(function(buf)
      return buf ~= args.buf
        and vim.api.nvim_buf_is_valid(buf)
        and vim.bo[buf].buflisted
        and vim.api.nvim_buf_get_name(buf) ~= ""
    end, vim.api.nvim_list_bufs())
    if #remaining == 0 then
      vim.schedule(function() vim.cmd("Alpha") end)
    end
  end,
})

-- Run once immediately
mute_snacks_borders()

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = mute_snacks_borders,
})

vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = mute_snacks_borders,
})
