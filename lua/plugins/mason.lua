return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "html-lsp",
        "css-lsp",
        "eslint-lsp",
        "tailwindcss-language-server",
        "ruff",
        "pyright",
        "csharp-language-server",
        "rust-analyzer",
        "typescript-language-server",
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        html = {},
        cssls = {},
        eslint = {},
        tailwindcss = {},
        ruff = {},
        pyright = {},
        csharp_ls = {},
        rust_analyzer = {},
        ts_ls = {},
      },
    },
  },
}
