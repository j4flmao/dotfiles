return {
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    opts = {
      ui = { border = "rounded" },
      ensure_installed = {
        "stylua", "shellcheck", "shfmt", "eslint_d",
      },
      max_concurrent_installers = 4,
      github = {
        download_url_template = "https://github.com/%s/releases/download/%s/%s",
      },
    },
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "mason.nvim" },
    opts = {
      ensure_installed = {
        "lua_ls", "pyright", "ts_ls",
        "rust_analyzer", "gopls",
        "bashls", "jsonls", "yamlls",
        "html", "cssls", "tailwindcss",
        "marksman", "clangd",
      },
      automatic_installation = true,
    },
  },

  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason.nvim",
      "mason-lspconfig.nvim",
      { "folke/lazydev.nvim", ft = "lua", opts = {} },
    },
    config = function()
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      local on_attach = function(_, bufnr)
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end
        map("n", "gd",         "<cmd>Telescope lsp_definitions<cr>", "Go to definition")
        map("n", "gD",         vim.lsp.buf.declaration,              "Go to declaration")
        map("n", "gr",         "<cmd>Telescope lsp_references<cr>",  "References")
        map("n", "gi",         vim.lsp.buf.implementation,           "Implementation")
        map("n", "K",          vim.lsp.buf.hover,                    "Hover doc")
        map("n", "<C-k>",      vim.lsp.buf.signature_help,           "Signature help")
        map("n", "<leader>ca", vim.lsp.buf.code_action,              "Code action")
        map("n", "<leader>cr", vim.lsp.buf.rename,                   "Rename")
        map("n", "<leader>D",  vim.lsp.buf.type_definition,          "Type definition")
        map("n", "[d",         vim.diagnostic.goto_prev,             "Prev diagnostic")
        map("n", "]d",         vim.diagnostic.goto_next,             "Next diagnostic")
        map("n", "<leader>d",  vim.diagnostic.open_float,            "Diagnostic float")
      end

      vim.diagnostic.config({
        virtual_text = { prefix = "●" },
        signs = true, underline = true,
        update_in_insert = false,
        float = { border = "rounded" },
      })

      local helper = function(markers, fname)
        if type(fname) ~= "string" or fname == "" then return nil end
        return vim.fs.dirname(vim.fs.find(markers, { path = fname, upward = true })[1])
          or vim.fs.dirname(fname)
      end

      local servers = {
        lua_ls = {
          settings = {
            Lua = {
              workspace = { checkThirdParty = false },
              telemetry = { enable = false },
            },
          },
        },
        pyright = {},
        ts_ls = {},
        rust_analyzer = {
          root_dir = function(fname)
            return helper({ "Cargo.toml", "Cargo.lock", ".git" }, fname)
          end,
          settings = {
            ["rust-analyzer"] = {
              checkOnSave = { command = "clippy" },
              cargo = { allFeatures = true },
              procMacro = { enable = true },
            },
          },
        },
        gopls = {
          root_dir = function(fname)
            return helper({ "go.mod", "go.work", ".git" }, fname)
          end,
          settings = {
            gopls = {
              analyses = { unusedparams = true, shadow = true },
              staticcheck = true,
              gofumpt = true,
            },
          },
        },
        bashls = {},
        jsonls = {},
        yamlls = {},
        html = {},
        cssls = {},
        tailwindcss = {},
        marksman = {},
        clangd = {
          root_dir = function(fname)
            return helper({ "compile_commands.json", "compile_flags.txt", "CMakeLists.txt", ".git" }, fname)
          end,
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders",
          },
        },
      }

      for server, config in pairs(servers) do
        local ok, err = pcall(function()
          require("lspconfig")[server].setup(vim.tbl_deep_extend("force", {
            capabilities = capabilities,
            on_attach = on_attach,
          }, config))
        end)
        if not ok then
          vim.notify(("[lsp] Skipping %s: %s"):format(server, err), vim.log.levels.WARN)
        end
      end
    end,
  },

  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      { "<leader>cf", function() require("conform").format({ async = true, lsp_fallback = true }) end, desc = "Format" },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "black" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        vue = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        go = { "goimports", "gofumpt" },
        java = { "google-java-format" },
        sh = { "shfmt" },
        bash = { "shfmt" },
      },
      format_on_save = {
        lsp_fallback = true,
        timeout_ms = 500,
      },
    },
  },

  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        javascript = { "eslint_d" },
        typescript = { "eslint_d" },
        javascriptreact = { "eslint_d" },
        typescriptreact = { "eslint_d" },
      }

      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("nvim-lint", { clear = true }),
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },
}
