local aug = vim.api.nvim_create_augroup("user", { clear = true })
local au = vim.api.nvim_create_autocmd

au("BufWritePost", {
	group = aug,
	callback = function()
		if vim.bo.filetype == "" then
			vim.cmd("filetype detect")
		end
	end,
})

au("FileType", {
	group = aug,
	callback = function()
		vim.opt_local.formatoptions:remove({ "r", "o" })
	end,
})

au("TextYankPost", {
	group = aug,
	callback = function()
		vim.hl.on_yank({ higroup = "IncSearch", timeout = 250 })
	end,
})

au("BufReadPost", {
	group = aug,
	callback = function(ev)
		local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
		if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

au("BufWritePre", {
	group = aug,
	callback = function()
		local view = vim.fn.winsaveview()
		vim.cmd([[keeppatterns %s/\s\+$//e]])
		vim.fn.winrestview(view)
	end,
})

au("FileType", {
	group = aug,
	pattern = { "markdown", "text", "gitcommit", "rst" },
	callback = function()
		vim.opt_local.spell = true
	end,
})
