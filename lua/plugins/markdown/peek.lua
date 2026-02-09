
return {
  {
    "toppair/peek.nvim",
    build = "deno task --quiet build:fast",
    ft = "markdown",
    config = function()
      require("peek").setup({
        app = "browser", -- Windowsならこれが安定
      })

      local peek = require("peek")

      -- トグル（開いてたら閉じる）
      vim.keymap.set("n", "<leader>mm", function()
        if peek.is_open() then
          peek.close()
        else
          peek.open()
        end
      end, { desc = "Peek Toggle" })
    end,
  },
}
