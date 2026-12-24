require("which-key").setup {
  marks = false,
  suggestions = 15,
  triggers = {
    { "<leader>", mode = { "n", "v" } },
    { "<localleader>", mode = { "n" } },
  },
  delay = 0, -- atau 50ms agar tetap nyaman
}
