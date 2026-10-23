return {
  "kawre/leetcode.nvim",
  build = ":TSUpdate html",
  lazy = true,
  init = function()
    -- lazy.nvim's `cmd` lazy-loading races with leetcode.nvim's own startup:
    -- loading the plugin first registers a 0-arg `:Leet`, and only upgrades
    -- it to accept subcommands once `leetcode.command.setup()` runs later.
    -- A lazy-loaded `:Leet <subcommand>` (e.g. `:Leet menu`) as the very
    -- first call hits the 0-arg version and errors with "Wrong number of
    -- arguments". Force the upgrade ourselves before dispatching.
    vim.api.nvim_create_user_command("Leet", function(cmd_opts)
      require("lazy.core.loader").load("leetcode.nvim", { cmd = "Leet" })

      -- leetcode.start() replaces the current buffer with :enew, which
      -- wipes the alpha dashboard buffer (bufhidden=wipe). That fires the
      -- BufDelete autocmd in config/autocmds.lua that reopens Alpha when no
      -- named buffers remain, landing right on top of the leetcode menu a
      -- tick later. Suppress it for the duration of this call.
      vim.g.leetcode_starting = true
      -- bootstrap exactly like the plugin's own first bare `:Leet` does
      -- (mounts the menu UI, registers the full `:Leet` command)
      require("leetcode.command").start_with_cmd()
      vim.g.leetcode_starting = false

      if cmd_opts.args ~= "" and cmd_opts.args ~= "menu" then
        require("leetcode.command").exec({ name = "Leet", args = cmd_opts.args })
      end
    end, { nargs = "*", bang = true, desc = "Open leetcode.nvim" })
  end,
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    lang = "rust",
    -- without this, `:Leet` silently no-ops whenever any other listed
    -- buffer is open (its default "standalone" mode expects an empty
    -- Neovim session) — needed since we invoke it from a normal session
    plugins = {
      non_standalone = true,
    },
    -- rust solutions are detached files with no Cargo.toml, so rust-analyzer
    -- (and `cargo clippy`) can't attach or lint them. Regenerate a Cargo.toml
    -- pointing at the current question on every question open, per the fix
    -- the plugin author endorsed: https://github.com/kawre/leetcode.nvim/issues/86
    injector = {
      ["rust"] = {
        before = { "#![allow(dead_code)]", "", "fn main() {}", "struct Solution;" },
      },
    },
    hooks = {
      ["question_enter"] = {
        function(question)
          if question.lang ~= "rust" then
            return
          end

          local cargo_path = require("leetcode.config").user.storage.home .. "/Cargo.toml"
          local content = ([[
[package]
name = "leetcode"
edition = "2024"

[lib]
name = "%s"
path = "%s"

[dependencies]
rand = "0.8"
regex = "1"
itertools = "0.14.0"
]]):format(question.q.frontend_id, question:path())

          local file = io.open(cargo_path, "w")
          if file then
            file:write(content)
            file:close()
            -- only restart if it's already attached; otherwise the first
            -- attach (once nvim-lspconfig lazy-loads) will pick up the
            -- Cargo.toml we just wrote on its own
            if #vim.lsp.get_clients({ name = "rust_analyzer" }) > 0 then
              vim.cmd("LspRestart rust_analyzer")
            end
          else
            vim.notify("leetcode.nvim: failed to write " .. cargo_path, vim.log.levels.ERROR)
          end
        end,
      },
    },
  },
}
