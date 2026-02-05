
return {
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = { "LspAttach" },
    config = function()
      -- 既存のLSPの行末エラー表示をオフにする
      vim.diagnostic.config({
        virtual_text = false,
      })

      require("tiny-inline-diagnostic").setup({
        preset = "modern",  -- 見やすいレイアウト
        options = {
          show_source = true,
          use_icons_from_diagnostic = true,
          multilines = true,
          show_all_diags_on_cursorline = false,
        },
      })

      -- トグルキー（邪魔な時に消せる）
      vim.keymap.set("n", "<leader>td", function()
        require("tiny-inline-diagnostic").toggle()
      end, { desc = "Toggle Inline Diagnostics" })
    end,
  },
}
