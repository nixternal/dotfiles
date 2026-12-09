-- lua/plugins/textobjects.lua
return {
  "nvim-treesitter/nvim-treesitter-textobjects",
  branch = "main",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    require("nvim-treesitter-textobjects").setup({ select = { lookahead = true } })
    local select = require("nvim-treesitter-textobjects.select").select_textobject
    local maps = {
      af = "@function.outer",
      ["if"] = "@function.inner",
      ac = "@class.outer",
      ic = "@class.inner",
      aa = "@parameter.outer",
      ia = "@parameter.inner",
    }
    for lhs, query in pairs(maps) do
      vim.keymap.set({ "x", "o" }, lhs, function()
        select(query, "textobjects")
      end, { desc = query })
    end
  end,
}
