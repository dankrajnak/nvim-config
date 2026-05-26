-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
local map = vim.keymap.set

map("n", "<Tab>", "<cmd>BufferLineCycleNext<cr>", {
  desc = "Next Buffer",
})

map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", {
  desc = "Previous Buffer",
})

-- Close current buffer
map("n", "<leader>x", function()
  Snacks.bufdelete()
end, {
  desc = "Close Buffer",
})

-- Close all buffers except current
map("n", "<leader>bx", function()
  Snacks.bufdelete.other()
end, {
  desc = "Close Other Buffers",
})

-- Toggle comment current line
map("n", "<leader>/", "gcc", {
  remap = true,
  desc = "Toggle Comment",
})

-- Toggle comment selection
map("x", "<leader>/", "gc", {
  remap = true,
  desc = "Toggle Comment",
})

-- Exit insert mode with jk
map("i", "jk", "<Esc>", {
  desc = "Exit Insert Mode",
})

-- Exit terminal mode with jk
map("t", "jk", [[<C-\><C-n>]], {
  desc = "Exit Terminal Mode",
})

map({ "n", "t" }, "<M-i>", function()
  Snacks.terminal.toggle(nil, {
    env = { SNACKS_TERM = "float" },
    win = { position = "float", width = 0.5, height = 0.5 },
  })
end, { desc = "Toggle Floating Terminal" })

map({ "n", "t" }, "<M-h>", function()
  Snacks.terminal.toggle(nil, {
    env = { SNACKS_TERM = "horizontal" },
    win = {
      position = "bottom",
      height = 0.3,
      title = "",
    },
  })
end, { desc = "Toggle Horizontal Terminal" })

map({ "n", "t" }, "<M-v>", function()
  Snacks.terminal.toggle(nil, {
    env = { SNACKS_TERM = "vertical" },
    win = {
      position = "right",
      width = 0.4,
      title = "",
    },
  })
end, { desc = "Toggle Vertical Terminal" })

-- LSP rename
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "LSP Rename" })

-- LSP go to definition (overrides <leader>gd git diff from snacks)
map("n", "<leader>gd", vim.lsp.buf.definition, { desc = "Go to Definition" })

-- LSP hover info
map("n", "K", function()
  vim.lsp.buf.hover({
    silent = true,
  })
end, {
  desc = "LSP Hover",
})
map("n", "<leader>ds", function()
  Snacks.picker.diagnostics_buffer({ layout = { preview = false } })
end, {
  desc = "Buffer Diagnostics",
})

vim.keymap.set("n", "<leader>gg", function()
  Snacks.lazygit()
end, {
  desc = "Lazygit",
})

