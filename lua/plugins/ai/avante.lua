return {
  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    build = "make",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      vim.env.OPENAI_API_KEY = "dummy-key"

      require("avante").setup({
        provider = "openai",
        auto_suggestions_provider = "openai",
        providers = {
          openai = {
            endpoint = "http://127.0.0.1:8080/v1",
            model = "qwen-1.5b-coder",
            timeout = 30000,
            max_tokens = 16384,
            extra_request_body = {
              temperature = 0,
            },
          },
        },
      })
    end,
  },
}
