return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>f", group = "Find" },
        { "<leader>h", group = "Git hunks" },
        { "<leader>n", group = "Notifications" },
        { "<leader>c", group = "Code", mode = { "n", "x" } },
        { "<leader>d", group = "Debug" },
      },
    },
  },
}
