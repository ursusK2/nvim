-- ------------------------------------------------------------
-- ウィンドウ移動 (Ctrl + h/j/k/l)
-- ------------------------------------------------------------
local opts = { noremap = true, silent = true }

vim.keymap.set('n', '<C-h>', '<C-w>h', opts)
vim.keymap.set('n', '<C-j>', '<C-w>j', opts)
vim.keymap.set('n', '<C-k>', '<C-w>k', opts)
vim.keymap.set('n', '<C-l>', '<C-w>l', opts)

-- Windows 端末等で <C-h> が Backspace と認識される場合の対策
vim.keymap.set('n', '<BS>', '<C-w>h', opts)
