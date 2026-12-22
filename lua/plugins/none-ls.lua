-- Customize None-ls sources

---@type LazySpec
local null_ls = require "null-ls"

-- `golangci-lint fmt --stdin` (v2) applies exactly the formatters enabled in
-- the project's .golangci.yaml, so save-time formatting matches CI.
-- Cloned from the gofmt builtin — same stdin -> stdout contract.
-- none-ls is an LSP client, so AstroNvim's lsp_auto_format save handler
-- applies it through vim.lsp.buf.format; no custom autocmd needed.
local golangci_lint_fmt = null_ls.builtins.formatting.gofmt.with {
  name = "golangci_lint_fmt",
  command = "golangci-lint",
  args = { "fmt", "--stdin" },
  timeout = 10000, -- golangci-lint can exceed the default on cold starts
}

return {
  {
    "nvimtools/none-ls.nvim",
    opts = function(_, opts)
      -- opts variable is the default configuration table for the setup function call

      -- Check supported formatters and linters
      -- https://github.com/nvimtools/none-ls.nvim/tree/main/lua/null-ls/builtins/formatting
      -- https://github.com/nvimtools/none-ls.nvim/tree/main/lua/null-ls/builtins/diagnostics

      -- Only insert new sources, do not replace the existing ones
      -- (If you wish to replace, use `opts.sources = {}` instead of the `list_insert_unique` function)
      opts.sources = require("astrocore").list_insert_unique(opts.sources, {
        golangci_lint_fmt,
        -- repairs broken JSON (missing quotes/commas, single quotes, comments)
        -- and formats it; requires the `fixjson` CLI (npm install -g fixjson)
        null_ls.builtins.formatting.fixjson,
        null_ls.builtins.code_actions.fixjson,
      })
    end,
  },
  {
    -- Sources installed through Mason (see `mason.lua`) are registered automatically
    "jay-babu/mason-null-ls.nvim",
    opts = {
      handlers = {
        -- deprecated in favor of trivy: never register it, even if it is still installed
        tfsec = function() end,
        -- the go pack installs goimports via Mason, which would auto-register it as
        -- a second Go formatter; imports are handled by golangci-lint fmt already
        goimports = function() end,
      },
    },
  },
}
