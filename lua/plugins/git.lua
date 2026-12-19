return {
	{ "tpope/vim-fugitive", lazy = false },
	{
		"dlyongemallo/diffview-plus.nvim",
		lazy = true,
		cmd = {
			"DiffviewOpen",
			"DiffviewClose",
			"DiffviewToggleFiles",
			"DiffviewFileHistory",
		},
	},
}
