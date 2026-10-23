-- ipynb.nvim only formats code cells (through LSP). This runs prettier over
-- the markdown cells, which the plugin skips.
local function find_prettier()
  for _, candidate in ipairs({ "prettier", vim.fn.expand("~/.bun/bin/prettier") }) do
    if vim.fn.executable(candidate) == 1 then
      return candidate
    end
  end
end

-- Returns the number of cells changed, or nil if formatting could not run.
local function format_markdown(state, quiet)
  local prettier = find_prettier()
  if not prettier then
    if not quiet then
      vim.notify("prettier not found (bun install -g prettier)", vim.log.levels.ERROR)
    end
    return nil
  end

  -- One prettier process for the whole notebook: node startup is ~0.25s, so
  -- one process per cell made saving a 51-markdown-cell notebook take ~12s.
  -- Cells are joined with an HTML comment, which prettier leaves alone and
  -- which ends any list or block, so formatting can't leak across cells.
  local marker = "<!-- ipynb-cell-break -->"
  local targets, sources = {}, {}
  for _, cell in ipairs(state.cells) do
    if cell.type == "markdown" and cell.source ~= "" then
      table.insert(targets, cell)
      table.insert(sources, cell.source)
    end
  end
  if #targets == 0 then
    return 0
  end

  local res = vim
    .system({ prettier, "--parser", "markdown" }, { stdin = table.concat(sources, "\n\n" .. marker .. "\n\n") })
    :wait()
  if res.code ~= 0 then
    vim.notify("prettier failed: " .. (res.stderr or ""), vim.log.levels.ERROR)
    return nil
  end

  local parts = vim.split(res.stdout, "\n*" .. vim.pesc(marker) .. "\n*", { trimempty = false })
  if #parts ~= #targets then
    vim.notify("prettier changed the cell count; markdown left unformatted", vim.log.levels.WARN)
    return nil
  end

  local changed = 0
  for i, cell in ipairs(targets) do
    local formatted = parts[i]:gsub("\n+$", "")
    if formatted ~= cell.source then
      cell.source = formatted
      changed = changed + 1
    end
  end

  if changed > 0 then
    require("ipynb.facade").refresh(state)
  end
  return changed
end

local function format_markdown_cells()
  local buf = vim.api.nvim_get_current_buf()
  local state = require("ipynb.state").get(buf)
  if not state then
    vim.notify("Not in a notebook buffer", vim.log.levels.WARN)
    return
  end
  local changed = format_markdown(state, false)
  if changed then
    if changed > 0 then
      vim.bo[buf].modified = true
    end
    vim.notify(("Formatted %d markdown cell(s)"):format(changed))
  end
end

-- ipynb.nvim saves through BufWriteCmd, which skips BufWritePre, so wrap the
-- save function instead. Skipped while the cell edit float is open, because
-- refreshing the facade would replace the buffer under the float.
local function format_on_save()
  local io = require("ipynb.io")
  local save = io.save_notebook
  io.save_notebook = function(buf, ...)
    local state = require("ipynb.state").get(buf)
    if state and not state.edit_state then
      pcall(format_markdown, state, true)
    end
    return save(buf, ...)
  end
end

return {
  "ajbucci/ipynb.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "neovim/nvim-lspconfig",
    "nvim-tree/nvim-web-devicons", -- optional, for language icons
    "folke/snacks.nvim", -- optional, for inline images
  },
  opts = {},
  config = function(_, opts)
    require("ipynb").setup(opts)
    -- format_on_save() -- disabled temporarily while debugging slow saves
    vim.api.nvim_create_user_command("NotebookFormatMarkdown", format_markdown_cells, {
      desc = "Format markdown cells with prettier",
    })
  end,
}
