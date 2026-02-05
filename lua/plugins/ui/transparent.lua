return {
  "xiyaowong/transparent.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.opt.termguicolors = true

    local function transparent_hl()
      local groups = {
        "Normal",
        "NormalNC",
        "SignColumn",
        "EndOfBuffer",
        "LineNr",
        "FoldColumn",
        "WinSeparator",
        "StatusLine",
        "StatusLineNC",
        "TabLine",
        "TabLineFill",
        "TabLineSel",
        "Pmenu",
        "NormalFloat",
        "FloatBorder",
      }
      for _, g in ipairs(groups) do
        vim.api.nvim_set_hl(0, g, { bg = "none" })
      end
    end

    -- transparent.nvim 自体の設定
    require("transparent").setup({
      extra_groups = {
        "NormalFloat",
        "Oil",
      },
    })

    -- 起動直後に1回
    transparent_hl()

    -- カラースキーム適用のたびに必ず透過を再適用（ここが重要）
    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = function()
        -- transparent.nvim側も一応実行
        pcall(require, "transparent")
        transparent_hl()
      end,
    })
  end,
}

