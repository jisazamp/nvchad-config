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

  -- Optional: have Mason read your configs & auto-install what they reference
  -- (nvim-lspconfig, nvim-lint, conform are supported for MasonInstallAll)
  -- See note below in section 5.
}
