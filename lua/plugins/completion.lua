return {
  "saghen/blink.cmp",
  opts = {
    enabled = function()
      -- In insert mode col('.') is past the last char; check one back
      local row = vim.fn.line(".") - 1
      local col = math.max(vim.fn.col(".") - 2, 0)
      local ok, node = pcall(vim.treesitter.get_node, {
        pos = { row, col },
        ignore_injections = false,
      })
      if ok and node then
        local n = node
        while n do
          if n:type():find("comment") then return false end
          n = n:parent()
        end
      end
      return true
    end,
    sources = {
      -- opts_extend merges sources.default, so disable non-LSP sources via providers
      providers = {
        buffer = { enabled = false },
        snippets = { enabled = false },
        path = { enabled = false },
      },
    },
  },
}
