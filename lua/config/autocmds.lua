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

