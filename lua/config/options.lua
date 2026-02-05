-- 行番号
vim.opt.number = true
vim.opt.relativenumber = true

-- 見やすさ系（ついでにおすすめ）
vim.opt.signcolumn = "yes"   -- 診断アイコンでガタつかない
vim.opt.cursorline = true    -- カーソル行をハイライト

-- バッファだけ閉じる
vim.keymap.set("n", "<leader>q", "<cmd>bd<cr>", { desc = "Close buffer" })

