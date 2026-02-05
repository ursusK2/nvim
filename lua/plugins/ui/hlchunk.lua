
return {
  {
    "shellRaining/hlchunk.nvim",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("hlchunk").setup({
        indent = {
          enable = true,
          chars = { "│" },
          style = {
            { fg = "#7c6f64" }, -- gruvboxに馴染む色
          },
        },
        chunk = {
          enable = true,
          use_treesitter = true,
          style = {
            { fg = "#83a598" }, -- 現在のコードブロック強調
          },
        },
        line_num = {
          enable = false,
        },
      })
    end,
  },
}
