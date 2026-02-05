return {
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    build = function()
      vim.fn["mkdp#util#install"]()
    end,
    config = function()
      vim.g.mkdp_auto_start = 0        -- 自動で開かない
      vim.g.mkdp_auto_close = 1        -- バッファ閉じたら閉じる
      vim.g.mkdp_refresh_slow = 0
      vim.g.mkdp_browser = ""          -- 既定ブラウザ
      vim.g.mkdp_echo_preview_url = 1  -- URL表示
    end,
    keys = {
      { "<leader>mp", "<cmd>MarkdownPreview<cr>", desc = "MarkdownPreview" }
    },
  },
}
