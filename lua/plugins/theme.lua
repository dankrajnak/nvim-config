return {
  {
    "LazyVim/LazyVim",
    opts = {
      -- `:colorscheme catppuccin` can silently fail to find colors/catppuccin.lua
      -- on the runtime path in time (no error shown, falls back to `hi clear`),
      -- leaving stock colors active instead of our overrides. Load it directly
      -- instead of going through the `:colorscheme` command.
      colorscheme = function()
        require("catppuccin").load()
      end,
    },
  },
  {
    "catppuccin/nvim",
    lazy = true,
    opts = {
      flavour = "mocha",
      transparent_background = false,
      -- Compiled colorscheme cache is LuaJIT bytecode; different Neovim builds
      -- (e.g. switching versions via bob) ship incompatible LuaJIT and can
      -- silently load stale/wrong colors from another version's cache.
      compile_path = vim.fn.stdpath("cache") .. "/catppuccin/" .. vim.version().major .. "." .. vim.version().minor,
      integrations = {
        lualine = {},
        bufferline = true,
        snacks = true,
        nvimtree = true,
        neotree = true,
        native_lsp = {
          enabled = true,
        },
      },
      custom_highlights = function(C)
        return {
          AlphaNormal = { bg = C.crust },
          -- Style only, no fg: Catppuccin merges these into its own groups,
          -- so the colors stay stock.
          ["@variable.parameter"] = { style = { "italic" } },
          ["@keyword.export"] = { style = { "italic" } },
          ["@keyword.return"] = { style = { "bold" } },
          WinSeparator = { fg = C.surface1 },
        }
      end,
      color_overrides = {
        mocha = {
          base = "#11111b", -- main editor background
          mantle = "#0d0d16", -- darker sidebars/floats
          crust = "#08080f", -- darkest areas
        },
      },
    },
  },
}
