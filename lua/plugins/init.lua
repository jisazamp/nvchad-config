return {
  -- LSP base (NVChad wires defaults for you)
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- Completion (NVChad's blink spec)
  { import = "nvchad.blink.lazyspec" },

  -- Treesitter (we'll ensure TS/TSX + friends)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "lua", "vim", "vimdoc",
        "javascript", "typescript", "tsx",
        "json", "jsonc",
        "html", "css",
        "dart",
      },
    },
  },

  -- Formatting (Conform)
  {
    "stevearc/conform.nvim",
    event = "BufReadPre",
    opts = function()
      return require("configs.conform")
    end,
  },

  -- Linting (eslint_d via nvim-lint)
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("configs.lint")
    end,
  },


  -- flutter-tools integrates dartls, hot-reload, dev log, etc.
  {
    "akinsho/flutter-tools.nvim",
    ft = { "dart" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim", -- optional, nicer UI
    },
    opts = function()
      local lsp = require("nvchad.configs.lspconfig")
      return {
        flutter_path = "flutter", -- on $PATH; set full path if needed
        widget_guides = { enabled = true },
        closing_tags = { enabled = true, highlight = "Comment", prefix = " // " },
        dev_log = { enabled = true, open_cmd = "tabedit" },
        lsp = {
          on_attach = lsp.on_attach,
          capabilities = lsp.capabilities,
          settings = {
            dart = {
              completeFunctionCalls = true,
              showTodos = true,
              updateImportsOnRename = true,
              renameFilesWithClasses = "prompt",
              enableSnippets = true,
              analysisExcludedFolders = { vim.fn.expand("$HOME/.pub-cache") },
            },
          },
        },
      }
    end,
  }

  -- Optional: have Mason read your configs & auto-install what they reference
  -- (nvim-lspconfig, nvim-lint, conform are supported for MasonInstallAll)
  -- See note below in section 5.
}
