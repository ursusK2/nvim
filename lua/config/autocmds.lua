vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function(args)
    -- oilバッファでは保存時処理を一切しない
    if vim.bo[args.buf].filetype == "oil" then
      return
    end

    -- ここに「末尾空白削除」とか「自動整形」がある人が多い
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "oil",
  callback = function()
    -- 他プラグインの干渉を止める
    vim.b.miniindentscope_disable = true
    vim.b.indent_blankline_enabled = false
  end,
})

-- PDF Viewer (Borewer)
vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = "*.pdf",
  callback = function(args)
    local buf = args.buf
    local file = vim.api.nvim_buf_get_name(buf)
    local alt = vim.fn.bufnr("#") -- 直前のバッファ

    vim.fn.jobstart({ "cmd", "/c", "start", file }, { detach = true })

    vim.schedule(function()
      if alt > 0 and vim.api.nvim_buf_is_valid(alt) then
        pcall(vim.cmd, "buffer " .. alt) -- oilに戻る想定
      end
      if vim.api.nvim_buf_is_valid(buf) then
        pcall(vim.cmd, "bwipeout " .. buf)
      end
    end)
  end,
})

-- <leader>mm で現在のファイルを既定のアプリ（MarkTextなど）で開く
vim.keymap.set("n", "<leader>mm", function()
  -- 現在開いているファイルのフルパスを取得
  local file = vim.fn.expand("%:p")
  -- ファイルが存在しない（新規バッファなど）場合は何もしない
  if file == "" then
    print("No file associated with this buffer")
    return
  end

  -- Windowsの既定のアプリで開く（非同期）
  vim.fn.jobstart({ "cmd", "/c", "start", "", file }, { detach = true })
  -- 実行したことをメッセージで通知（お好みで）
  print("Opened in external editor: " .. vim.fn.fnamemodify(file, ":t"))
end, { desc = "Open current file in external app" })
