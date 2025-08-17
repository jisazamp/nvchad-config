local conform = require "conform"

return {
  -- Always prefer project-local binaries first
  -- (node_modules/.bin/{prettier,prettierd,eslint_d})
  -- This makes "format on save" match your repo config.
  default_format_opts = {
    lsp_format = "fallback",
  },
  format_on_save = function(bufnr)
    -- Disable if file is huge / generated, tweak as you like
    return { timeout_ms = 2000, lsp_fallback = false }
  end,

  -- Pick one stack you like; these are good defaults:
  -- If you run prettierd, it's fast & reads your config automatically.
  -- If you want eslint --fix too, keep eslint_d second and stop after first.
  formatters_by_ft = {
    javascript = { "prettierd", "eslint_d" },
    javascriptreact = { "prettierd", "eslint_d" },
    typescript = { "prettierd", "eslint_d" },
    typescriptreact = { "prettierd", "eslint_d" },
    json = { "prettierd" },
    jsonc = { "prettierd" },
    html = { "prettierd" },
    css = { "prettierd" },
    dart = { "dart_format" },
    ["*"] = {},
  },

  -- Run only the first available formatter above
  -- (so Prettier doesn't fight ESLint etc.)
  formatters = {
    prettierd = { prepend_args = {} },
    eslint_d = { prepend_args = { "--fix" } },
  },
}
