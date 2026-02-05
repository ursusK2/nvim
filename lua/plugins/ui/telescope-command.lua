
return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "LinArcX/telescope-command-palette.nvim",
    },
    config = function()
      local telescope = require("telescope")

      telescope.setup({
        extensions = {
          command_palette = {
            {
              "Git",
	      { "Repo", "lua vim.cmd('terminal git remote -v')" },
              { "Status",  "lua vim.cmd('terminal git status')" },
              { "Log",     "lua vim.cmd('terminal git log --oneline --graph --decorate')" },
              { "Diff",    "lua vim.cmd('terminal git diff')" },
              { "Branches","lua vim.cmd('terminal git branch')" },
            },
            {
              "Node",
              { "Dev Server", "lua vim.cmd('terminal npm run dev')" },
              { "Build",      "lua vim.cmd('terminal npm run build')" },
              { "Test",       "lua vim.cmd('terminal npm test')" },
            },
            {
              "Docker",
              { "Compose Up",   "lua vim.cmd('terminal docker compose up -d')" },
              { "Compose Down", "lua vim.cmd('terminal docker compose down')" },
              { "PS",           "lua vim.cmd('terminal docker ps')" },
            },
          },
        },
      })

      telescope.load_extension("command_palette")

      vim.keymap.set("n", "<leader>cp", "<cmd>Telescope command_palette<CR>", { desc = "Command Palette" })
    end,
  },
}
