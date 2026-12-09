return {
  { "folke/lazydev.nvim", ft = "lua", opts = {} },

  {
    "neovim/nvim-lspconfig",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "mason-org/mason-lspconfig.nvim",
      "WhoIsSethDaniel/mason-tool-installer.nvim",
      { "j-hui/fidget.nvim", opts = {} },
      "saghen/blink.cmp",
    },
    config = function()
      local mason_bin = vim.fn.stdpath("data") .. "/mason/bin/"
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      local servers = {
        arduino_language_server = {
          cmd = {
            mason_bin .. "arduino-language-server",
            "-clangd",
            mason_bin .. "clangd",
            "-cli",
            vim.fn.expand("~/.local/bin/arduino-cli"),
            "-cli-config",
            vim.fn.expand("~/.arduino15/arduino-cli.yaml"),
          },
          capabilities = {
            textDocument = { semanticTokens = vim.NIL },
            workspace = { semanticTokens = vim.NIL },
          },
        },
        basedpyright = {
          settings = {
            basedpyright = {
              analysis = { typeCheckingMode = "basic", useLibraryCodeForTypes = true },
            },
          },
        },
        bashls = {},
        clangd = {},
        cssls = {},
        harper_ls = {
          filetypes = {
            "c",
            "cpp",
            "gitcommit",
            "javascript",
            "lua",
            "markdown",
            "python",
            "rust",
            "sh",
            "text",
            "typescript",
          },
        },
        html = {},
        jinja_lsp = {
          filetypes = { "jinja", "jinja2", "html.jinja", "htmldjango" },
          workspace_required = false,
        },
        jsonls = {},
        lua_ls = { settings = { Lua = { completion = { callSnippet = "Replace" } } } },
        marksman = {},
        ruff = {},
        rust_analyzer = {},
        taplo = {},
        ts_ls = {},
        typos_lsp = {
          init_options = {
            diagnosticSeverity = "Hint",
          },
        },
        yamlls = {},
      }

      -- servers + formatters/linters, installed automatically on startup
      local ensure = vim.tbl_keys(servers)
      vim.list_extend(ensure, {
        "clang-format",
        "codelldb",
        "debugpy",
        "djlint",
        "eslint_d",
        "prettier",
        "shellcheck",
        "shfmt",
        "stylua",
      })
      require("mason-tool-installer").setup({ ensure_installed = ensure })

      for name, opts in pairs(servers) do
        opts.capabilities = vim.tbl_deep_extend("force", {}, capabilities, opts.capabilities or {})
        vim.lsp.config(name, opts)
      end

      vim.lsp.config("djlint", {
        cmd = { "djlint", "--lsp" },
        filetypes = { "htmldjango", "jinja", "html.jinja" },
        capabilities = capabilities,
      })
      vim.lsp.enable("djlint")

      require("mason-lspconfig").setup({ automatic_enable = true })

      vim.diagnostic.config({
        severity_sort = true,
        float = { border = "rounded", source = "if_many" },
        virtual_text = { spacing = 2, prefix = "●" },
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user_lsp", { clear = true }),
        callback = function(ev)
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          local map = function(keys, fn, desc, mode)
            vim.keymap.set(mode or "n", keys, fn, { buffer = ev.buf, desc = "LSP: " .. desc })
          end

          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "x" })
          map("<leader>fs", "<cmd>FzfLua lsp_document_symbols<CR>", "Document [S]ymbols")
          map("<leader>fd", "<cmd>FzfLua diagnostics_document<CR>", "[D]iagnostics")
          map("<leader>uh", function()
            vim.lsp.inlay_hint.enable(
              not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }),
              { bufnr = ev.buf }
            )
          end, "Toggle inlay hints")

          if client and client.name == "ruff" then
            client.server_capabilities.hoverProvider = false
          end
        end,
      })
    end,
  },
}
