-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Prepend fnm's default Node.js to PATH so LSP servers (eslint, ts_ls, etc.)
-- use Node 20+ instead of the old system node at /usr/local/bin/node (v16).
-- Node 16 doesn't support the regex `v` flag used by ESLint 9+, causing:
--   "Invalid regular expression flags" errors in textDocument/diagnostic.
-- Prioritize .git root over LSP root for file/grep pickers, so searches always
-- cover the whole repo even when ts_ls attaches to a nested package.json.
vim.g.root_spec = { { ".git" }, "lsp", "cwd" }

local fnm_node_bin = vim.fn.expand("$HOME") .. "/Library/Application Support/fnm/aliases/default/bin"
if vim.fn.isdirectory(fnm_node_bin) == 1 then
  vim.env.PATH = fnm_node_bin .. ":" .. vim.env.PATH
end
