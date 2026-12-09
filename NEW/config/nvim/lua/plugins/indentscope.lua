return {
  "nvim-mini/mini.indentscope",
  version = false,
  event = { "BufReadPost", "BufNewFile" },
  opts = {
    symbol = "╎",
    options = { try_as_border = true },
  },
  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "help", "lazy", "mason", "oil", "trouble", "toggleterm", "dapui_*", "notify" },
      callback = function()
        vim.b.miniindentscope_disable = true
      end,
    })
  end,
}
