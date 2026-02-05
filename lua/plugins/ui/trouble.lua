return {
  "folke/trouble.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = { { "<leader>xx", "<Cmd>Trouble<CR>", desc = "TroubleToggle" } },
  config = function()
    require("trouble").setup()
  end,
}
