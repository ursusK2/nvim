
return {
  {
    "L3MON4D3/LuaSnip",
    event = "InsertEnter",
    dependencies = {
      "rafamadriz/friendly-snippets", -- 既製スニペット集
    },
    config = function()
      local luasnip = require("luasnip")

      -- VSCode形式のスニペットを読み込み（遅延）
      require("luasnip.loaders.from_vscode").lazy_load()

      -- 選択範囲を包む系が使える（任意）
      luasnip.config.setup({
        history = true,
        updateevents = "TextChanged,TextChangedI",
        enable_autosnippets = false,
      })
    end,
  },
}
