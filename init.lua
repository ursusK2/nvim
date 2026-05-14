-- leader key setting---------------------------------------
vim.g.mapleader = " "
------------------------------------------------------------
-- .env 読み込み（先に読み込む）
------------------------------------------------------------
require("config.env")
require("config.options")
require("config.autocmds")

------------------------------------------------------------
-- lazy.nvim bootstrap
------------------------------------------------------------
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

------------------------------------------------------------
-- Plugins（lua/plugins を読み込む）
------------------------------------------------------------
require("lazy").setup(require("plugins"), {})

-- ---------------------------------------------------------
-- キーマップ設定（プラグインの後に読み込む）
-- ---------------------------------------------------------
require("config.keymaps")

------------------------------------------------------------
-- ヤンクをクリップボードへコピー
------------------------------------------------------------
vim.opt.clipboard = "unnamedplus"

-- WezTerm (SSH環境) で OSC 52 経由のクリップボード連携
vim.g.clipboard = {
  name = "OSC 52",
  copy = {
    ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
    ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
  },
  paste = {
    ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
    ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
  },
}

------------------------------------------------------------
-- スペース設定
------------------------------------------------------------
vim.opt.expandtab = true -- タブをスペースへ変換
vim.opt.tabstop = 2 -- タブの幅
vim.opt.shiftwidth = 2 -- インデント幅
vim.opt.softtabstop = 2 -- タブ入力時の幅
vim.opt.smartindent = true -- 改行時に前の行のインデントを維持

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.smartindent = true
  end,
})
