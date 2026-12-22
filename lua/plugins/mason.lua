---@type LazySpec
return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {
        -- install language servers
        "lua-language-server",
        "terraform-ls",
        "vtsls",

        -- install formatters
        "stylua",

        -- install linters
        "trivy",

        -- sqlfluff is both a linter and a formatter; mason-null-ls registers
        -- both sources automatically once Mason installs it
        "sqlfluff",

        -- install debuggers
        "debugpy",

        -- install any other package
        "tree-sitter-cli",
      },
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = function(_, opts)
      -- the terraform pack adds tfsec, which is deprecated in favor of trivy
      opts.ensure_installed = vim.tbl_filter(function(tool) return tool ~= "tfsec" end, opts.ensure_installed or {})
    end,
  },
}
