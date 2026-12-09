return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(buf)
        local gs = require("gitsigns")
        local m = function(l, r, d)
          vim.keymap.set("n", l, r, { buffer = buf, desc = d })
        end
        m("]h", function()
          gs.nav_hunk("next")
        end, "Next hunk")
        m("[h", function()
          gs.nav_hunk("prev")
        end, "Prev hunk")
        m("<leader>hp", gs.preview_hunk, "Preview hunk")
        m("<leader>hs", gs.stage_hunk, "Stage hunk")
        m("<leader>hr", gs.reset_hunk, "Reset hunk")
        m("<leader>hb", gs.blame_line, "Blame line")
        m("<leader>hd", gs.diffthis, "Diff this")
      end,
    },
  },
}
