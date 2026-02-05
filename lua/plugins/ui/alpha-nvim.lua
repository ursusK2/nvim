
return {
  {
    "goolord/alpha-nvim",
    lazy = false,
    priority = 1000,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      dashboard.section.header.val = {
        "███╗   ██╗ █████╗  ██████╗ ██╗   ██╗██╗███╗   ███╗",
        "████╗  ██║██╔══██╗██╔═══██╗██║   ██║██║████╗ ████║",
        "██╔██╗ ██║███████║██║   ██║██║   ██║██║██╔████╔██║",
        "██║╚██╗██║██╔══██║██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
        "██║ ╚████║██║  ██║╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
        "╚═╝  ╚═══╝╚═╝  ╚═╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
      }

      alpha.setup(dashboard.opts)

      -- alphaからNew fileする時だけ、空バッファを許可するフラグ
      vim.g.__alpha_allow_empty = 0

      -- alpha のボタンは「文字列コマンド」しか受け付けないので、
      -- :lua でフラグを立ててから enew する
      dashboard.section.buttons.val = {
        dashboard.button(
          "e",
          "  New file",
          ":lua vim.g.__alpha_allow_empty = 1<CR>:ene <BAR> startinsert<CR>"
        ),
        dashboard.button("f", "  Find file", ":Telescope find_files<CR>"),
        dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
        dashboard.button("q", "  Quit", ":qa<CR>"),
      }

      alpha.setup(dashboard.opts)

      -- 引数なし起動ならダッシュボード表示
      if vim.fn.argc() == 0 then
        vim.schedule(function()
          alpha.start()
        end)
      end

      -- No Name を見つけたら alpha に戻す（ただし New file 直後は例外）
      vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter" }, {
        callback = function()
          local buf = vim.api.nvim_get_current_buf()
          local name = vim.api.nvim_buf_get_name(buf)

          if name == "" and vim.bo[buf].buftype == "" and not vim.bo[buf].modified then
            -- alphaのNew fileで作った No Name は1回だけ許す
            if vim.g.__alpha_allow_empty == 1 then
              vim.g.__alpha_allow_empty = 0
              return
            end

            vim.schedule(function()
              if vim.bo.filetype == "alpha" then
                return
              end
              alpha.start()
              pcall(vim.cmd, "bwipeout " .. buf)
            end)
          end
        end,
      })

      -- 手動でホームに戻る
      vim.keymap.set("n", "<leader>h", "<cmd>Alpha<CR>", { desc = "Home (Alpha)" })
    end,
  },
}
