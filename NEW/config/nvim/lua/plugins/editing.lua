return {
  {
    "kylechui/nvim-surround",
    event = "VeryLazy",
    opts = {},
  },
  {
    "m4xshen/autoclose.nvim",
    event = "InsertEnter",
    opts = {
      keys = {
        [">"] = { escape = false, close = false, pair = "><" },
      },
    },
  },
  {
    "smjonas/inc-rename.nvim",
    cmd = "IncRename",
    opts = {},
    keys = {
      {
        "<leader>cr",
        function()
          return ":IncRename " .. vim.fn.expand("<cword>")
        end,
        expr = true,
        desc = "Rename (incremental)",
      },
    },
  },
  {
    "RRethy/vim-illuminate",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      delay = 200,
      large_file_cutoff = 2000,
      providers = { "lsp", "treesitter", "regex" },
    },
    config = function(_, opts)
      require("illuminate").configure(opts)
      local map = vim.keymap.set
      map("n", "<A-n>", require("illuminate").goto_next_reference, { desc = "Next reference" })
      map("n", "<A-p>", require("illuminate").goto_prev_reference, { desc = "Prev reference" })
      map(
        { "o", "x" },
        "<A-i>",
        require("illuminate").textobj_select,
        { desc = "Select reference" }
      )
    end,
  },
  {
    "benomahony/uv.nvim",
    ft = "python",
    opts = { picker_integration = true },
  },
}
