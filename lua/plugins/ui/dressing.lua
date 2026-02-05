
return {
  {
    "stevearc/dressing.nvim",
    event = "VeryLazy",
    config = function()
      require("dressing").setup({
        input = {
          enabled = true,
          default_prompt = "➤ ",
          trim_prompt = true,
          title_pos = "center",
          relative = "cursor",
        },

        select = {
          enabled = true,
          backend = { "telescope", "builtin" }, -- Telescope優先
          trim_prompt = true,
          telescope = require("telescope.themes").get_dropdown({
            previewer = false,
            width = 0.5,
          }),
        },
      })
    end,
  },
}
