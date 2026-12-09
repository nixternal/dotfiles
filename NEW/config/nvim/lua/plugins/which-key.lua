return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>b", group = "[B]uffer" },
        { "<leader>c", group = "[C]ode", mode = { "n", "x" } },
        { "<leader>d", group = "[D]ebug" },
        { "<leader>f", group = "[F]ind" },
        { "<leader>g", group = "[G]it Hunk", mode = { "n", "v" } },
        { "<leader>n", group = "[N]otifications" },
        { "<leader>r", group = "[R]ename" },
        { "<leader>s", group = "[S]earch" },
        { "<leader>t", group = "[T]oggle / [T]ab / [T]rouble" },
        { "<leader>w", group = "[W]orkspace"}
      },
    },
  },
}
