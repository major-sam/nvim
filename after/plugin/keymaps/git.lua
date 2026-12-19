local wk = require("which-key")

wk.add({
	{ "<leader>g", icon = "", group = "Git & Diff" },
	{
		"<F5>",
		function()
			vim.cmd.Git("add -A")
			vim.cmd.Git("commit")
		end,
		desc = "Git: Stage All & Commit",
	},
	{ "<F6>", "<cmd>Git push<cr>", desc = "Git: Push" },
	{
		"<C-F6>",
		function()
			vim.cmd.Git("add -A")
			vim.cmd.Git("commit --amend --no-edit")
			vim.cmd.Git("push --force-with-lease")
		end,
		desc = "Git: Amend & Force Push",
	},
	{ "<leader>gg", "<cmd>Git<cr>", desc = "Fugitive Status" },
	{
		"<leader>gG",
		function()
			require("gitgraph").draw({}, { all = true, max_count = 5000 })
		end,
		desc = "GitGraph - Draw",
	},
	{
		"<leader>gs",
		function()
			Snacks.picker.git_status()
		end,
		desc = "Git Status (Snacks)",
	},
	{
		"<leader>gS",
		function()
			Snacks.picker.git_stash()
		end,
		desc = "Git Stash",
	},
	{
		"<leader>gb",
		function()
			Snacks.picker.git_branches()
		end,
		desc = "Git Branches",
	},
	{
		"<leader>gB",
		function()
			Snacks.gitbrowse()
		end,
		desc = "Git Browse",
		mode = { "n", "v" },
	},
	{
		"<leader>gl",
		function()
			Snacks.picker.git_log()
		end,
		desc = "Git Log",
	},
	{
		"<leader>gL",
		function()
			Snacks.picker.git_log_line()
		end,
		desc = "Git Log Line",
	},
	{
		"<leader>gd",
		function()
			Snacks.picker.git_diff()
		end,
		desc = "Git Diff (Hunks)",
	},
	{
		"<leader>gf",
		function()
			Snacks.picker.git_log_file()
		end,
		desc = "Git Log File",
	}, -- GitHub (Snacks)
	{
		"<leader>gi",
		function()
			Snacks.picker.gh_issue()
		end,
		desc = "GitHub Issues (open)",
	},
	{
		"<leader>gI",
		function()
			Snacks.picker.gh_issue({ state = "all" })
		end,
		desc = "GitHub Issues (all)",
	},
	{
		"<leader>gp",
		function()
			Snacks.picker.gh_pr()
		end,
		desc = "GitHub Pull Requests (open)",
	},
	{
		"<leader>gP",
		function()
			Snacks.picker.gh_pr({ state = "all" })
		end,
		desc = "GitHub Pull Requests (all)",
	}, -- Diffview
	{ "<leader>gdo", "<Cmd>DiffviewOpen<CR>", desc = "Open Diffview (Conflicts)" },
	{ "<leader>gdc", "<Cmd>DiffviewClose<CR>", desc = "Close Diffview" },
	{
		"<leader>gdf",
		"<Cmd>DiffviewFileHistory %<CR>",
		desc = "Diffview Current File History",
	},
	{
		"<leader>gdt",
		"<Cmd>DiffviewToggleFiles<CR>",
		desc = "Diffview Toggle Files",
	},
})
