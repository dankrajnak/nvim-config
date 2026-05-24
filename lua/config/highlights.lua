local function mute_snacks_borders()
  -- Catppuccin Mocha-ish dark border/background
  vim.api.nvim_set_hl(0, "SnacksPickerBorder", {
    fg = "#313244",
    bg = "#1e1e2e",
  })

  vim.api.nvim_set_hl(0, "SnacksBorder", {
    fg = "#313244",
    bg = "#1e1e2e",
  })

  -- Some Snacks picker layouts use these too
  vim.api.nvim_set_hl(0, "SnacksPickerInputBorder", {
    fg = "#313244",
    bg = "#1e1e2e",
  })

  vim.api.nvim_set_hl(0, "SnacksPickerListBorder", {
    fg = "#313244",
    bg = "#1e1e2e",
  })

  vim.api.nvim_set_hl(0, "SnacksPickerPreviewBorder", {
    fg = "#313244",
    bg = "#1e1e2e",
  })
end

vim.api.nvim_create_autocmd({ "ColorScheme", "User" }, {
  pattern = { "*", "VeryLazy" },
  callback = mute_snacks_borders,
})
