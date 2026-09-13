-- markview.nvim's "fancy comments" feature needs OXY2DEV's fork of the
-- `comment` parser (adds a `type` field on task nodes for feat/fix/todo/etc)
-- instead of the default stsewd/tree-sitter-comment nvim-treesitter ships.
vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").comment = {
      install_info = {
        url = "https://github.com/OXY2DEV/tree-sitter-comment",
        branch = "main",
        revision = "87bb8707b694e7d9820947f21be36d6ce769e5cc",
        queries = "queries",
      },
    }
  end,
})

return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = {
      "markdown",
      "markdown_inline",
      "html",
      "latex",
      "typst",
      "yaml",
      "comment",
    },
  },
}
