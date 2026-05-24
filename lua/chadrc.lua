-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.nvdash = {
	load_on_startup = true,
	header = {
	  "           ▄ ▄                   ",
	  "       ▄   ▄▄▄     ▄ ▄▄▄ ▄ ▄     ",
	  "       █ ▄ █▄█ ▄▄▄ █ █▄█ █ █     ",
	  "    ▄▄ █▄█▄▄▄█ █▄█▄█▄▄█▄▄█ █     ",
	  "  ▄ █▄▄█ ▄ ▄▄ ▄█ ▄▄▄▄▄▄▄▄▄▄▄▄▄▄  ",
	  "  █▄▄▄▄ ▄▄▄ █ ▄ ▄▄▄ ▄ ▄▄▄ ▄ ▄ █ ▄",
	  "▄ █ █▄█ █▄█ █ █ █▄█ █ █▄█ ▄▄▄ █ █",
	  "█▄█ ▄ █▄▄█▄▄█ █ ▄▄█ █ ▄ █ █▄█▄█ █",
	  "    █▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄█ █▄█▄▄▄█    ",
	  "                                 ",
	  "                                 ",
	  "                                 ",
	},

	buttons = {
	  { txt = "  Find File", keys = "ff", cmd = ":lua Snacks.picker.files()" },
	  { txt = "  Recent Files", keys = "fo", cmd = ":lua Snacks.picker.recent()" },
	  { txt = "󰈭  Find Word", keys = "fw", cmd = ":lua Snacks.picker.grep()" },
	  { txt = "󱥚  Themes", keys = "th", cmd = ":lua require('nvchad.themes').open()" },
	  { txt = "  Mappings", keys = "ch", cmd = "NvCheatsheet" },

	  -- { txt = "─", no_gap = true, rep = true },
	  --
	  -- {
	  --   txt = function()
	  --     local stats = require("lazy").stats()
	  --     local ms = math.floor(stats.startuptime) .. " ms"
	  --     return "  Loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms
	  --   end,
	  --   hl = "NvDashFooter",
	  --   no_gap = true,
	  -- },
	  --
	  -- { txt = "─", no_gap = true, rep = true },
	},
  }

M.base46 = {
	theme = "aquarium",

	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

-- M.nvdash = { load_on_startup = true }
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
-- }

-- vim.api.nvim_create_autocmd("BufDelete", {
	-- callback = function()
	--   local bufs = vim.t.bufs
	--   if #bufs == 1 and vim.api.nvim_buf_get_name(bufs[1]) == "" then
	-- 	vim.cmd "Nvdash"
	--   end
	-- end,
--   })

return M
