return {
	{ "nvim-lua/plenary.nvim" },
	{ "MunifTanjim/nui.nvim" },
	{ "nvim-tree/nvim-web-devicons", lazy = true },

	-- ディレクトリ単位でまとめて読み込む
	{ import = "plugins.ui" },
	{ import = "plugins.filetree" },
	{ import = "plugins.format"},

	-- ファイル単位のプラグイン
	{ import = "plugins.lsp" },
	{ import = "plugins.autopairs" },
	{ import = "plugins.peek" },
	{ import = "plugins.cmp" },
	{ import = "plugins.lunasnip" },
  { import = "plugins.markdown" },
}

