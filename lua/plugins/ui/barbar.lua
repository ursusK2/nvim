return {
  "romgrk/barbar.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  init = function()
    vim.g.barbar_auto_setup = false
  end,
  config = function()
    require("barbar").setup()
    vim.keymap.set("n", "<A-,>", "<Cmd>BufferPrevious<CR>")
    vim.keymap.set("n", "<A-.>", "<Cmd>BufferNext<CR>")
    vim.keymap.set("n", "<A-c>", "<Cmd>BufferClose<CR>")
    -- nvim-treeより後に読み込ませるのが重要
    vim.keymap.set("n", "<Tab>", "<Cmd>BufferNext<CR>", { silent = true })
    vim.keymap.set("n", "<S-Tab>", "<Cmd>BufferPrevious<CR>", { silent = true })
  end,
}
