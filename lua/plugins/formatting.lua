-- File types prettier should format
local prettier_fts = {
  "css",
  "graphql",
  "html",
  "javascript",
  "javascriptreact",
  "json",
  "jsonc",
  "less",
  "markdown",
  "scss",
  "typescript",
  "typescriptreact",
  "yaml",
}

return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      -- Wire prettier into every relevant file type
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      for _, ft in ipairs(prettier_fts) do
        opts.formatters_by_ft[ft] = opts.formatters_by_ft[ft] or {}
        table.insert(opts.formatters_by_ft[ft], "prettier")
      end

      -- Use the project-local prettier binary when available,
      -- falling back to whatever is on PATH
      opts.formatters = opts.formatters or {}
      opts.formatters.prettier = {
        command = function(_, ctx)
          local local_bin = vim.fs.find("node_modules/.bin/prettier", {
            upward = true,
            path = ctx.dirname,
          })[1]
          return local_bin or "prettier"
        end,
      }

      opts.formatters_by_ft.rust = { "rustfmt" }
    end,
  },
}
