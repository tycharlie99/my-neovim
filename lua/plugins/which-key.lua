return {
  {
    "folke/which-key.nvim",
    version = "^3.17.0",
    event = "VeryLazy",
    opts = {
      triggers = {
        { "<leader>" },
        { "<C-w>" },
        { "g" },
        { "z" },
      },
      icons = {
        mappings = false,
      },
      plugins = {
        registers = false,
        spelling = {
          enabled = false,
        },
        presets = {
          operators = false,
          motions = false,
          text_objects = false,
          nav = false,
          z = false,
          g = false,
        },
      },
      spec = {
        { "<leader>f", group = "Telescope" },
        { "<leader>d", group = "LSP" },

        { "gt", desc = "Next tab" },
        { "gT", desc = "Previous tab" },
        { "gi", desc = "Resume inserting at the last insert position" },
        { "gv", desc = "Reselect the last visual selection" },

        -- Labels for Neovim's built-in LSP mappings.
        { "gr", group = "LSP" },
        { "grr", desc = "Find references" },
        { "gri", desc = "Go to implementation" },
        { "grt", desc = "Go to type definition" },
        { "grn", desc = "Rename symbol" },
        { "gra", desc = "Code action" },
        { "grx", desc = "Run code lens" },
        { "gO", desc = "List document symbols" },

        { "za", desc = "Toggle fold under the cursor" },
        { "zA", desc = "Toggle folds recursively" },
        { "zo", desc = "Open fold under the cursor" },
        { "zO", desc = "Open all folds under the cursor" },
        { "zc", desc = "Close fold under the cursor" },
        { "zC", desc = "Close all folds under the cursor" },
        { "zm", desc = "Fold one more level" },
        { "zr", desc = "Open one fold level" },
        { "zM", desc = "Close all folds" },
        { "zR", desc = "Open all folds" },

        { "g'", hidden = true },
        { "g`", hidden = true },

        -- Use the window preset for the other Ctrl-w commands.
        { "<C-w>p", desc = "Go to previous window" },
        { "<C-w>c", desc = "Close window" },
        { "<C-w><C-d>", hidden = true },
      },
    },
  },
}
