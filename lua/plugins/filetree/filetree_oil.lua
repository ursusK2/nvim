return {
  "stevearc/oil.nvim",
  cmd = "Oil",
  keys = {
    { "<leader>e", "<cmd>Oil<cr>", desc = "Oil File Explorer"},
  },
  opts = {
    -- "name" は絶対入れない（Oil側が禁止してる）
    columns = {
      "icon",
      -- "permissions",  -- 好きならON
      -- "size",         -- 好きならON
      -- "mtime",        -- 好きならON
    },
    view_options = {
      show_hidden = true,
    },
    keymaps = {
      ["q"] = "actions.close",
      },
  },
  config = function (_, opts)
    require("oil").setup(opts)

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "oil",
      callback = function ()
        vim.b.cmp_enabled = false
      end,
    })
  end,
  dependencies = { "nvim-tree/nvim-web-devicons" },
}

