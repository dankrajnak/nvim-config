-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Prioritize .git root over LSP root for file/grep pickers, so searches always
-- cover the whole repo even when ts_ls attaches to a nested package.json.
vim.g.root_spec = { { ".git" }, "lsp", "cwd" }

-- Prepend mise's shims dir to PATH so LSP servers (eslint, ts_ls, etc.) and
-- Mason installers can find node/npm. Neovim's PATH is inherited from
-- whatever launched it, and mise isn't activated in the interactive shell
-- (no `mise activate` in config.fish), so the shims dir is otherwise absent.
local mise_shims = vim.fn.expand("$HOME") .. "/.local/share/mise/shims"
if vim.fn.isdirectory(mise_shims) == 1 then
  vim.env.PATH = mise_shims .. ":" .. vim.env.PATH
end

-- Keep custom spellfile words inside the dotfiles repo (instead of the
-- untracked ~/.local/share/nvim default) so `zg` additions get versioned.
vim.opt.spellfile = vim.fn.stdpath("config") .. "/spell/en.utf-8.add"
