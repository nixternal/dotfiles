return {
	{
		"ibhagwan/fzf-lua",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		cmd = "FzfLua",
		opts = {},
		keys = {
			{ "<leader>sf", "<cmd>FzfLua files<CR>", desc = "Search files" },
			{ "<leader>sg", "<cmd>FzfLua live_grep<CR>", desc = "Search grep" },
			{ "<leader>sb", "<cmd>FzfLua buffers<CR>", desc = "Search buffers" },
			{ "<leader><leader>", "<cmd>FzfLua buffers<CR>", desc = "Buffers" },
			{ "<leader>sh", "<cmd>FzfLua helptags<CR>", desc = "Search help" },
			{ "<leader>sk", "<cmd>FzfLua keymaps<CR>", desc = "Search keymaps" },
			{ "<leader>sr", "<cmd>FzfLua resume<CR>", desc = "Search resume" },
			{ "<leader>sw", "<cmd>FzfLua grep_cword<CR>", desc = "Search word" },
			{ "<leader>sd", "<cmd>FzfLua diagnostics_workspace<CR>", desc = "Search diagnostics" },
			{ "<leader>s.", "<cmd>FzfLua oldfiles<CR>", desc = "Search recent" },
			{ "<leader>/", "<cmd>FzfLua blines<CR>", desc = "Search in buffer" },
			{ "<leader>sy", "<cmd>Noice history<CR>", desc = "Notification history" },
			{
				"<leader>sn",
				function()
					require("fzf-lua").files({ cwd = vim.fn.stdpath("config") })
				end,
				desc = "Neovim files",
			},
		},
	},
	{
		"stevearc/oil.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		cmd = "Oil",
		keys = {
			{ "-", "<cmd>Oil<CR>", desc = "File explorer (parent dir)" },
			{ "<leader>e", "<cmd>Oil --float<CR>", desc = "File explorer (float)" },
		},
		opts = { view_options = { show_hidden = true } },
	},
	{
		"christoomey/vim-tmux-navigator",
		cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight" },
		keys = {
			{ "<C-h>", "<cmd>TmuxNavigateLeft<CR>" },
			{ "<C-j>", "<cmd>TmuxNavigateDown<CR>" },
			{ "<C-k>", "<cmd>TmuxNavigateUp<CR>" },
			{ "<C-l>", "<cmd>TmuxNavigateRight<CR>" },
		},
	},
}
