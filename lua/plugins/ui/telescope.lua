return {
  ----------------------------------------------------------
  -- Telescope（コマンドパレット）
  ----------------------------------------------------------
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("telescope").setup({})
    end,
    keys = {
      -- VSCodeのCtrl+Shift+Pみたいなやつ
      { "<leader>p", "<cmd>Telescope commands<cr>", desc = "Command Palette" },
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live Grep" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
    },
  },

  ----------------------------------------------------------
  -- which-key（キーバインドガイド）
  ----------------------------------------------------------
  {
    "folke/which-key.nvim",
    config = function()
      require("which-key").setup({})
    end,
  },
}

