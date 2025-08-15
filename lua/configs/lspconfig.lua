-- Base NVChad defaults (keymaps, capabilities, etc.)
require("nvchad.configs.lspconfig").defaults()

-- Enable the servers you need.
-- NOTE: In modern lspconfig, TypeScript is `ts_ls` (rename from tsserver).
-- If you're on an older lspconfig, switch "ts_ls" -> "tsserver".
local servers = {
  "ts_ls",        -- TypeScript / TSX / React
  "eslint",       -- ESlint LSP (optional if you just use eslint_d linting)
  "html",
  "cssls",
  "jsonls",
  -- add others you like: "tailwindcss", etc.
}

vim.lsp.enable(servers)

-- Per-server tweaks (use native vim.lsp.config)
-- Disable ts formatting so Conform/Prettier handles it:
vim.lsp.config("ts_ls", {
  -- cmd = { "typescript-language-server", "--stdio" }, -- Mason provides this
  settings = {
    typescript = { format = { enable = false } },
    javascript = { format = { enable = false } },
  },
  -- Useful filetypes for TS/React/React Native:
  filetypes = {
    "typescript","typescriptreact","typescript.tsx",
    "javascript","javascriptreact","javascript.jsx"
  },
})

-- Avoid deno attaching to non-deno projects
vim.lsp.config("denols", {
  root_dir = vim.fs.root(0, { "deno.json", "deno.jsonc" }), -- only if deno config exists
})

-- JSON: schemastore (works even without plugin; lspconfig pulls schemas)
vim.lsp.config("jsonls", {
  settings = { json = { validate = { enable = true } } },
})

-- TailwindCSS (uncomment if you use Tailwind, incl. NativeWind)
-- vim.lsp.config("tailwindcss", {})
