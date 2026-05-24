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
        lualine = true,
        bufferline = true,
        snacks = true,
        nvimtree = true,
        neotree = true,
        native_lsp = {
          enabled = true,
        },
      },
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
