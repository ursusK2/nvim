return {
	{ "nvim-lua/plenary.nvim" },
	{ "MunifTanjim/nui.nvim" },
	{ "nvim-tree/nvim-web-devicons", lazy = true },

	-- ディレクトリ単位でまとめて読み込む
	{ import = "plugins.ui" },
	{ import = "plugins.filetree" },
	{ import = "plugins.format"},
  { import = "plugins.lsp-cmp"},
  { import = "plugins.ai"},
--  { import = "plugins.markdown"},

	-- ファイル単位のプラグイン
}

