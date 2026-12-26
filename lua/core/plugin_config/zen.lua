require("zen-mode").setup {
  window = {
    backdrop = 0.90,
    -- width = 0.75, -- 95\% dari lebar editor
    width = 72,
    height = 40,
    options = {
      signcolumn = "yes",
      number = false,
      foldcolumn = "0",
      scrolloff = 999,
      list = false,
      -- cursorline = false,
      conceallevel = 3,
      -- list = true,
    },
  },
  plugins = {
    twilight = { enabled = true },
  },
  on_open = function(win)
    vim.cmd "Limelight"
  end,
  on_close = function()
    vim.cmd "Limelight!"
  end,
}

local g = vim.g
g.limelight_default_coefficient = 0.65
