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
        ["*"] = {
          keys = {
            {
              "gd",
              function()
                local params = vim.lsp.util.make_position_params()
                vim.lsp.buf_request(0, "textDocument/definition", params, function(err, result, ctx)
                  if err or not result or vim.tbl_isempty(result) then return end
                  local locations = vim.islist(result) and result or { result }
                  local cwd = vim.fn.getcwd() .. "/"
                  local in_project = vim.tbl_filter(function(loc)
                    local uri = loc.uri or loc.targetUri
                    return uri and vim.uri_to_fname(uri):sub(1, #cwd) == cwd
                  end, locations)
                  local candidates = #in_project > 0 and in_project or locations
                  if #candidates == 1 then
                    local client = vim.lsp.get_client_by_id(ctx.client_id)
                    vim.lsp.util.jump_to_location(candidates[1], client and client.offset_encoding)
                  else
                    Snacks.picker.lsp_definitions()
                  end
                end)
              end,
              desc = "Goto Definition",
              has = "definition",
            },
          },
        },
        html = {},
        cssls = {},
        eslint = {},
        oxlint = { mason = false },
        tailwindcss = {
          settings = {
            tailwindCSS = {
              experimental = {
                classRegex = {
                  { "cva\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
                  { "cx\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
                },
              },
            },
          },
        },
        ruff = {},
        pyright = {},
        csharp_ls = {},
        rust_analyzer = {
          settings = {
            ["rust-analyzer"] = {
              check = {
                command = "clippy",
              },
            },
          },
        },
        ts_ls = {},
      },
    },
  },
}
