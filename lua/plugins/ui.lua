local bufferline = require("bufferline")
local header = [[






            ▄ ▄                   
        ▄   ▄▄▄     ▄ ▄▄▄ ▄ ▄     
        █ ▄ █▄█ ▄▄▄ █ █▄█ █ █     
     ▄▄ █▄█▄▄▄█ █▄█▄█▄▄█▄▄█ █     
   ▄ █▄▄█ ▄ ▄▄ ▄█ ▄▄▄▄▄▄▄▄▄▄▄▄▄▄  
   █▄▄▄▄ ▄▄▄ █ ▄ ▄▄▄ ▄ ▄▄▄ ▄ ▄ █ ▄
 ▄ █ █▄█ █▄█ █ █ █▄█ █ █▄█ ▄▄▄ █ █
 █▄█ ▄ █▄▄█▄▄█ █ ▄▄█ █ ▄ █ █▄█▄█ █
     █▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄█ █▄█▄▄▄█    
                                  
 Knowledge before speech or action
                                  
]]
return {
  {
    "snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          pick = function(cmd, opts)
            return LazyVim.pick(cmd, opts)()
          end,
          header = header,
          -- stylua: ignore
          ---@type snacks.dashboard.Item[]
          -- keys = {
          --   { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          --   { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          --   { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
          --   { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          --   { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
          --   { icon = " ", key = "s", desc = "Restore Session", section = "session" },
          --   { icon = " ", key = "x", desc = "Lazy Extras", action = ":LazyExtras" },
          --   { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
          --   { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          -- },
        },
      },
      picker = {
        prompt = " 𖠁 ",
        hidden = true,
        sources = {
          explorer = {
            title = "",
            hidden = true,
          },
          files = {
            hidden = true,
          },
          grep = {
            hidden = true,
          },
        },
      },
      lazygit = {
        -- Don't auto-generate a theme from the colorscheme — use config.yml instead
        configure = false,
      },
    },
  },
  {
    "goolord/alpha-nvim",
    opts = function()
      local dashboard = require("alpha.themes.dashboard")
      local logo = header
      dashboard.section.header.val = vim.split(logo, "\n")

  -- stylua: ignore
  dashboard.section.buttons.val = {
    dashboard.button("f", " " .. " Find file",       "<cmd> lua LazyVim.pick()() <cr>"),
    dashboard.button("r", " " .. " Recent files",    [[<cmd> lua LazyVim.pick("oldfiles")() <cr>]]),
    -- dashboard.button("g", " " .. " Find text",       [[<cmd> lua LazyVim.pick("live_grep")() <cr>]]),
    dashboard.button("s", " " .. " Restore Session", [[<cmd> lua require("persistence").load() <cr>]]),
    -- dashboard.button("x", " " .. " Lazy Extras",     "<cmd> LazyExtras <cr>"),
    dashboard.button("l", "󰒲 " .. " Lazy",            "<cmd> Lazy <cr>"),
    dashboard.button("q", " " .. " Quit",            "<cmd> qa <cr>"),
  }
      for _, button in ipairs(dashboard.section.buttons.val) do
        button.opts.hl = "AlphaButtons"
        button.opts.hl_shortcut = "Comment"
      end
      dashboard.section.header.opts.hl = "AlphaHeader"

      vim.api.nvim_set_hl(0, "AlphaHeader", {
        link = "Identifier",
      })

      dashboard.section.buttons.opts.hl = "AlphaButtons"
      dashboard.section.footer.opts.hl = "Ignore"
      dashboard.section.footer.val = {}

      dashboard.opts.layout[1].val = 8
      return dashboard
    end,
    config = function(_, dashboard)
      -- close Lazy and re-open when the dashboard is ready
      if vim.o.filetype == "lazy" then
        vim.cmd.close()
        vim.api.nvim_create_autocmd("User", {
          once = true,
          pattern = "AlphaReady",
          callback = function()
            require("lazy").show()
          end,
        })
      end

      require("alpha").setup(dashboard.opts)

      vim.api.nvim_create_autocmd("User", {
        pattern = "AlphaReady",
        callback = function()
          vim.opt_local.winhighlight = "Normal:AlphaNormal"
        end,
      })

      -- vim.api.nvim_create_autocmd("User", {
      --   once = true,
      --   pattern = "LazyVimStarted",
      --   callback = function()
      --     local stats = require("lazy").stats()
      --     local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
      --     dashboard.section.footer.val = "⚡ Neovim loaded "
      --       .. stats.loaded
      --       .. "/"
      --       .. stats.count
      --       .. " plugins in "
      --       .. ms
      --       .. "ms"
      --     pcall(vim.cmd.AlphaRedraw)
      --   end,
      -- })
    end,
  },
  {
    "folke/noice.nvim",
    opts = {
      cmdline = {
        view = "cmdline", -- view for rendering the cmdline. Change to `cmdline` to get a classic cmdline at the bottom
        format = {
          cmdline = { pattern = "^:", icon = "𖠁", lang = "vim" },
          search_down = { kind = "search", pattern = "^/", icon = " ", lang = "regex" },
          search_up = { kind = "search", pattern = "^%?", icon = " ", lang = "regex" },
          filter = { pattern = "^:%s*!", icon = "$", lang = "bash" },
          lua = { pattern = { "^:%s*lua%s+", "^:%s*lua%s*=%s*", "^:%s*=%s*" }, icon = "", lang = "lua" },
          help = { pattern = "^:%s*he?l?p?%s+", icon = "" },
          input = { view = "cmdline_input", icon = "󰥻 " }, -- Used by input()
        },
      },
    },
  },
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        -- indicator = {
        --   style = "underline",
        -- },
        -- separator_style = "padded_slant",
        hover = {
          enabled = true,
          delay = 200,
          reveal = { "close" },
        },
        custom_filter = function(buf_number)
          return vim.bo[buf_number].buftype ~= "terminal"
        end,
        -- Clicking a tab runs `:buffer` in the *focused* window. If focus is in a
        -- non-editor window (Claude terminal split, neo-tree, a float), the file
        -- would hijack it. Route the buffer to a real editor window instead.
        left_mouse_command = function(bufnum)
          local function is_editor_win(win)
            if vim.api.nvim_win_get_config(win).relative ~= "" then
              return false -- floating window
            end
            if vim.wo[win].winfixbuf then
              return false -- window pinned to its buffer
            end
            return vim.bo[vim.api.nvim_win_get_buf(win)].buftype == ""
          end
          if not is_editor_win(vim.api.nvim_get_current_win()) then
            for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
              if is_editor_win(win) then
                vim.api.nvim_set_current_win(win)
                break
              end
            end
          end
          vim.api.nvim_set_current_buf(bufnum)
        end,
      },
    },
  },
  {
    "folke/which-key.nvim",
    opts = {
      preset = "modern",
      triggers = {
        { "<auto>", mode = "nxsot" }, -- exclude visual (v) mode
      },
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    init = function()
      vim.g.lualine_laststatus = vim.o.laststatus
      if vim.fn.argc(-1) > 0 then
        -- set an empty statusline till lualine loads
        vim.o.statusline = " "
      else
        -- hide the statusline on the starter page
        vim.o.laststatus = 0
      end
    end,
    opts = function()
      -- PERF: we don't need this lualine require madness 🤷
      local lualine_require = require("lualine_require")
      lualine_require.require = require

      local icons = LazyVim.config.icons

      vim.o.laststatus = vim.g.lualine_laststatus

      -- Load the catppuccin-mocha lualine theme and patch the c-section
      -- background to our custom crust override. The alpha extension renders
      -- only the c section (all others are empty), so it becomes invisible
      -- against the dashboard background.
      local theme = require("lualine.themes.catppuccin-mocha")
      do
        local ok, palettes = pcall(require, "catppuccin.palettes")
        if ok then
          local p = palettes.get_palette()
          for _, mode in pairs(theme) do
            if type(mode) == "table" and type(mode.c) == "table" then
              mode.c.bg = p.crust
            end
          end
        end
      end

      local opts = {
        options = {
          theme = theme,
          globalstatus = vim.o.laststatus == 3,
          disabled_filetypes = { statusline = { "ministarter", "snacks_dashboard" } },
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch" },

          lualine_c = {
            LazyVim.lualine.root_dir(),
            {
              "diagnostics",
              symbols = {
                error = icons.diagnostics.Error,
                warn = icons.diagnostics.Warn,
                info = icons.diagnostics.Info,
                hint = icons.diagnostics.Hint,
              },
            },
            { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
            { LazyVim.lualine.pretty_path() },
          },
          lualine_x = {
            Snacks.profiler.status(),
          -- stylua: ignore
          -- {
          --   function() return require("noice").api.status.command.get() end,
          --   cond = function() return package.loaded["noice"] and require("noice").api.status.command.has() end,
          --   color = function() return { fg = Snacks.util.color("Statement") } end,
          -- },
          -- -- stylua: ignore
          -- {
          --   function() return require("noice").api.status.mode.get() end,
          --   cond = function() return package.loaded["noice"] and require("noice").api.status.mode.has() end,
          --   color = function() return { fg = Snacks.util.color("Constant") } end,
          -- },
          -- stylua: ignore
          {
            function() return "  " .. require("dap").status() end,
            cond = function() return package.loaded["dap"] and require("dap").status() ~= "" end,
            color = function() return { fg = Snacks.util.color("Debug") } end,
          },
          -- stylua: ignore
          {
            require("lazy.status").updates,
            cond = require("lazy.status").has_updates,
            color = function() return { fg = Snacks.util.color("Special") } end,
          },
            {
              "diff",
              symbols = {
                added = icons.git.added,
                modified = icons.git.modified,
                removed = icons.git.removed,
              },
              source = function()
                local gitsigns = vim.b.gitsigns_status_dict
                if gitsigns then
                  return {
                    added = gitsigns.added,
                    modified = gitsigns.changed,
                    removed = gitsigns.removed,
                  }
                end
              end,
            },
          },
          -- lualine_y = {
          --   { "location", padding = { left = 0, right = 1 } },
          -- },
          lualine_z = {
            function()
              return " " .. os.date("%I:%M"):gsub("^0", "")
            end,
          },
        },
        extensions = {
          "neo-tree",
          "lazy",
          "fzf",
          -- Hide statusline entirely on the alpha dashboard
          {
            filetypes = { "alpha" },
            sections = {},
            inactive_sections = {},
          },
        },
      }

      -- do not add trouble symbols if aerial is enabled
      -- And allow it to be overriden for some buffer types (see autocmds)
      if vim.g.trouble_lualine and LazyVim.has("trouble.nvim") then
        local trouble = require("trouble")
        local symbols = trouble.statusline({
          mode = "symbols",
          groups = {},
          title = false,
          filter = { range = true },
          format = "{kind_icon}{symbol.name:Normal}",
          hl_group = "lualine_c_normal",
        })
        table.insert(opts.sections.lualine_c, {
          symbols and symbols.get,
          cond = function()
            return vim.b.trouble_lualine ~= false and symbols.has()
          end,
        })
      end

      return opts
    end,
  },
}
