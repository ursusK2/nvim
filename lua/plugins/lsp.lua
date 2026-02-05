return {
  -- LSPサーバー管理
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    build = ":MasonUpdate",
    opts = {
      ui = {
        border = "rounded",
      },
    },
  },

  -- LSP設定の橋渡しとサーバー設定
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      -- Masonの設定
      require("mason").setup()

      -- LSPサーバーのセットアップ（lspconfig）
      local lspconfig = require("lspconfig")

      -- デフォルトの構成
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

      -- Mason-lspconfigの設定
      local mason_lspconfig = require("mason-lspconfig")
      mason_lspconfig.setup({
        ensure_installed = {
          "lua_ls",
          "ts_ls",
          "pyright",
          "html",
          "cssls",
          "jsonls",
	  "marksman",
	  "emmet_ls",
	  "yamlls",
	  "bashls",
	  "dockerls",
        },
        automatic_installation = true,
        handlers = {
          function(server_name)
            -- 各サーバーの個別設定ファイルがあるか確認
            -- lua/lsp/servers/{server_name}.lua を探す
            local has_custom_opts, custom_opts = pcall(require, "lsp.servers." .. server_name)
            local opts = {
              capabilities = capabilities,
            }

            if has_custom_opts then
              opts = vim.tbl_deep_extend("force", opts, custom_opts)
            end

            lspconfig[server_name].setup(opts)
          end,
        },
      })

      -- LSPキーマップの設定 (LspAttach時に有効化)
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", {}),
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
          vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
          vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
          vim.keymap.set("n", "<leader>f", function()
            vim.lsp.buf.format({ async = true })
          end, opts)
        end,
      })
    end,
  },
}
