
return {
  {
    "Bekaboo/dropbar.nvim",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = {
      "nvim-tree/nvim-web-devicons", -- アイコン欲しければ
    },
    config = function()
      require("dropbar").setup()

      -- 任意：パンくず選択（ピックモード）
      local api = require("dropbar.api")
      vim.keymap.set("n", "<leader>;", api.pick, { desc = "Dropbar: pick symbols" })
      vim.keymap.set("n", "[;", api.goto_context_start, { desc = "Dropbar: go to context start" })
      vim.keymap.set("n", "];", api.select_next_context, { desc = "Dropbar: select next context" })
    end,
  },
}
