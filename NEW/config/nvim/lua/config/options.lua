local g, o, opt = vim.g, vim.o, vim.opt

g.have_nerd_font = true
g.loaded_perl_provider = 0
g.loaded_ruby_provider = 0

o.termguicolors = true
o.spelllang = "en_us"
o.wrap = true
o.textwidth = 79
o.breakindent = true
o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = "yes"
o.scrolloff = 10
o.mouse = "c"
o.showmode = false
o.splitright = true
o.splitbelow = true

o.foldmethod = "expr"
o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
o.foldlevel = 99
o.foldlevelstart = 99

o.tabstop = 2
o.softtabstop = 2
o.shiftwidth = 2
o.expandtab = true
o.smartindent = true

o.ignorecase = true
o.smartcase = true
o.inccommand = "split"

o.undofile = true
o.swapfile = false
o.updatetime = 250
o.timeoutlen = 1000

o.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

vim.filetype.add({ extension = { njk = "html" } })
vim.lsp.log.set_level("warn")
