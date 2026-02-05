return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "<leader>t", "<cmd>NvimTreeToggle<cr>", desc = "NvimTree Toggle" },
    { "<leader>t", "<cmd>NvimTreeFindFile<cr>", desc = "NvimTree Find File"},
  },
  opts = {
    view = { width = 35 },
    renderer = {
      highlight_git = true,
      icons = { show = { git = true} },
    },
    git = { enable = true },
    filters = { dotfiles = false },
  },
}

