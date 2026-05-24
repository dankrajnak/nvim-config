require "nvchad.autocmds"

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = { "*.js", "*.jsx", "*.ts", "*.tsx" },
  callback = function()
    if vim.fn.exists ":LspEslintFixAll" > 0 then
      vim.cmd "LspEslintFixAll"
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "javascriptreact", "typescriptreact", "html", "css" },
  callback = function()
    vim.opt_local.iskeyword:append "-"
  end,
})

