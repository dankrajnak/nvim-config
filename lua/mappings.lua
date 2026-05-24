require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("n", "q", "<Nop>", { desc = "Disable macro recording" })
map("n", "Q", function()
  vim.api.nvim_feedkeys("q", "n", false)
end, { desc = "Record macro" })
map("i", "jk", "<ESC>`^")

-- Terminal buffer: leave Terminal-mode (like insert in :term) to Normal mode
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode to Normal" })

map({ "n", "v" }, "<C-s>", "<cmd> w <cr>")
map("i", "<C-s>", "<Esc><cmd> w <cr>")

-- Right-click context menu
map({ "n", "v" }, "<RightMouse>", function()
  require("menu.utils").delete_old_menus()
  vim.cmd.exec '"normal! \\<RightMouse>"'

  local buf = vim.api.nvim_win_get_buf(vim.fn.getmousepos().winid)
  local options = vim.bo[buf].ft == "NvimTree" and "nvimtree" or "default"

  require("menu").open(options, { mouse = true })
end, {})

map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP code action" })
map("n", "gr", function()
  Snacks.picker.lsp_references()
end, { desc = "LSP Go to references" })
map("n", "<leader>ds", function()
  vim.diagnostic.open_float()
end, { desc = "LSP diagnostic float" })

map("n", "<leader>fr", "<cmd>GrugFar<cr>", { desc = "Search and replace" })
map("n", "<leader>re", "<cmd>checktime<cr>", { desc = "Reload file from disk" })

-- Snacks picker (replaces Telescope)
map("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "Find files" })
map("n", "<leader>fw", function() Snacks.picker.grep({ args = { "--ignore-case" } }) end, { desc = "Live grep" })
map("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "Find buffers" })
map("n", "<leader>fo", function() Snacks.picker.recent() end, { desc = "Recent files" })
map("n", "<leader>fh", function() Snacks.picker.help() end, { desc = "Help pages" })
map("n", "<leader>fc", function() Snacks.picker.command_history() end, { desc = "Command history" })

map("n", "<leader>gg", function() Snacks.lazygit() end, { desc = "Lazygit" })
-- map({ "n", "t" }, "<A-i>", function()
--   Snacks.terminal.toggle(nil, {
--     win = {
--       position = "float",
--       border = "rounded",
--       width = 0.7,
--       height = 0.7,
--     },
--   })
-- end, { desc = "Toggle floating terminal" })

map("n", "<leader>bx", function()
  require("nvchad.tabufline").closeAllBufs(false)
end, { desc = "Close all buffers except current" })
