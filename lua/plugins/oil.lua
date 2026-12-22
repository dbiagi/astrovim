return {
  {
    "stevearc/oil.nvim",
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
      default_file_explorer = true,
      skip_confirm_for_simple_edits = true,
      delete_to_trash = true,
      watch_for_changes = true,
      view_options = {
        show_hidden = true,
        is_always_hidden = function(name, bufnr)
          local always_hidden = {
            [".git"] = true,
            [".idea"] = true,
            [".vscode"] = true,
            ["node_modules"] = true,
          }

          return always_hidden[name] == true
        end,
      },
      keymaps = {
        ["g?"] = { "actions.show_help", mode = "n" },
        ["<CR>"] = "actions.select",
        ["<C-s>"] = false,
        ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
        ["<C-t>"] = { "actions.select", opts = { tab = true } },
        ["<C-p>"] = "actions.preview",
        ["<C-c>"] = { "actions.close", mode = "n" },
        ["<C-l>"] = "actions.refresh",
        ["-"] = { "actions.parent", mode = "n" },
        ["_"] = { "actions.open_cwd", mode = "n" },
        ["`"] = { "actions.cd", mode = "n" },
        ["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
        ["gs"] = { "actions.change_sort", mode = "n" },
        ["gx"] = "actions.open_external",
        ["g."] = { "actions.toggle_hidden", mode = "n" },
        ["g\\"] = { "actions.toggle_trash", mode = "n" },
      },
    },
    lazy = false,
    dependencies = {
      { "nvim-mini/mini.icons", opts = {} },
    },
  },
  {
    "benomahony/oil-git.nvim",
    dependencies = { "stevearc/oil.nvim" },
  },
  {
    "AstroNvim/astrocore",
    opts = {
      rooter = {
        enabled = false,
      },
      autocmds = {
        oil_set_root_once = {
          {
            event = "VimEnter",
            desc = "Set Neovim root once on startup to the launch directory",
            once = true,
            callback = function() vim.cmd.cd(vim.fn.getcwd()) end,
          },
        },
      },
    },
  },
}
