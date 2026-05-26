return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
  {
    "catppuccin/nvim",
    lazy = true,
    opts = {
      flavour = "mocha",
      transparent_background = false,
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
          WinSeparator = { fg = C.surface1 },
        }
      end,
      color_overrides = {
        mocha = {
          base = "#11111b", -- main editor background
          mantle = "#0c0c14", -- darker sidebars/floats
          crust = "#08080f", -- darkest areas
        },
      },
    },
  },
}
