return {
  "levouh/tint.nvim",
  event = "VeryLazy",
  config = function()
    require("tint").setup({
      tint = -45,
      saturation = 0.6,
    })
  end,
}

