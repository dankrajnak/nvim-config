return {
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      view = {
        width = 40,
      },
    },
  },

  {
    "antosha417/nvim-lsp-file-operations",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = true,
  },

  { "rafamadriz/friendly-snippets", enabled = false },
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  { "nvim-telescope/telescope.nvim", enabled = false },

  {
    "folke/snacks.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      lazygit = {
        enabled = true,
        configure = true,
        config = {
          merging = {
            manualCommit = true,
          },
          gui = {
            theme = {
              activeBorderColor = { "#f2cdcd", "bold" },
              inactiveBorderColor = { "#a6adc8" },
              searchingActiveBorderColor = { "#f9e2af" },
              optionsTextColor = { "#89b4fa" },
              selectedLineBgColor = { "#313244" },
              inactiveViewSelectedLineBgColor = { "#6c7086" },
              cherryPickedCommitFgColor = { "#f2cdcd" },
              cherryPickedCommitBgColor = { "#45475a" },
              markedBaseCommitFgColor = { "#89b4fa" },
              markedBaseCommitBgColor = { "#f9e2af" },
              unstagedChangesColor = { "#f38ba8" },
              defaultFgColor = { "#cdd6f4" },
            },
          },
        },
      },
      picker = {
        enabled = true,
        layout = {
          preset = "default",
          layout = {
            title = "{title}",
          },
        },
        prompt = "  ",
        toggles = {
          hidden = false,
          ignored = false,
        },
        sources = {
          files = { hidden = true, ignored = false },
          grep = { hidden = true },
        },
      },
    },
    config = function(_, opts)
      require("snacks").setup(opts)
      -- Link snacks window highlights to NvChad's float colors
      local hl = vim.api.nvim_set_hl
      hl(0, "SnacksNormal", { link = "NormalFloat" })
      hl(0, "SnacksNormalNC", { link = "NormalFloat" })
      hl(0, "SnacksWinSeparator", { link = "WinSeparator" })
      hl(0, "SnacksPickerBorder", { link = "Comment" })
      hl(0, "SnacksTitle", { link = "FloatTitle" })
      hl(0, "SnacksFooter", { link = "FloatTitle" })
      hl(0, "SnacksPickerDir", { link = "Comment" })
      hl(0, "SnacksPickerPathHidden", { link = "Comment" })
      hl(0, "SnacksPickerPathIgnored", { link = "Comment" })
    end,
  },

  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    config = true,
    keys = {
      { "<leader>a", nil, desc = "AI/Claude Code" },
      { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
      { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
      { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
      { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
      { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
      { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
      { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
      {
        "<leader>as",
        "<cmd>ClaudeCodeTreeAdd<cr>",
        desc = "Add file",
        ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
      },
      -- Diff management
      { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
      { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
    },
  },
  {
    "kylechui/nvim-surround",
    version = "^4.0.0", -- Use for stability; omit to use `main` branch for the latest features
    event = "VeryLazy",
    -- Optional: See `:h nvim-surround.configuration` and `:h nvim-surround.setup` for details
    -- config = function()
    --     require("nvim-surround").setup({
    --         -- Put your configuration here
    --     })
    -- end
  },
  { "windwp/nvim-ts-autotag", event = "InsertEnter", opts = {} },
  { "nvzone/volt", lazy = true },
  { "nvzone/menu", lazy = true },

  {
    "JoosepAlviste/nvim-ts-context-commentstring",
    lazy = true,
    opts = { enable_autocmd = false },
  },
  {
    "numToStr/Comment.nvim",
    lazy = false,
    config = function()
      require("Comment").setup {
        pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
      }
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      opts.enabled = function()
        if vim.bo.filetype == "markdown" then
          return false
        end
        local context = require "cmp.config.context"
        if context.in_treesitter_capture "comment" or context.in_syntax_group "Comment" then
          return false
        end
        return true
      end
      return opts
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "lua",
        "luadoc",
        "printf",
        "vim",
        "vimdoc",
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
      },
    },
  },

  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      require("nvim-treesitter.configs").setup {
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ["at"] = "@jsx_element.outer",
              ["it"] = "@jsx_element.inner",
              ["af"] = "@function.outer",
              ["if"] = "@function.inner",
            },
          },
        },
      }
    end,
  },
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    config = function()
      require("grug-far").setup()
    end,
  },

  {
    "windwp/nvim-autopairs",
    opts = {
      check_ts = true,
      ts_config = {
        javascript = { "string", "template_string" },
        typescript = { "string", "template_string" },
      },
    },
  },

  {
    "felixcuello/neovim-cursor",
    lazy = false,
    config = function()
      require("neovim-cursor").setup {
        split = {
          position = "right",
          size = 0.35,
        },
      }
    end,
  },
}
