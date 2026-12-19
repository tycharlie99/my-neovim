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
        { "<leader>b", group = "Buffer" },
        { "<leader>d", group = "LSP" },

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
        { "zo", desc = "Open fold under the cursor" },
        { "zO", desc = "Open all fold under the cursor" },
        { "zc", desc = "Close fold under the cursor" },
        { "zC", desc = "Close all fold under the cursor" },

        { "g'", hidden = true },
        { "g`", hidden = true },
        { "gb", hidden = true },
        { "gc", hidden = true },

        { "<C-w>H", hidden = true },
        { "<C-w>J", hidden = true },
        { "<C-w>K", hidden = true },
        { "<C-w>L", hidden = true },
        { "<C-w>s", hidden = true },
        { "<C-w>v", hidden = true },
        { "<C-w>o", hidden = true },
        { "<C-w>w", hidden = true },
        { "<C-w>x", hidden = true },
        { "<C-w>+", hidden = true },
        { "<C-w><", hidden = true },
        { "<C-w>>", hidden = true },
        { "<C-w>_", hidden = true },
        { "<C-w>|", hidden = true },
        { "<C-w><C-d>", hidden = true },
      },
    },
  },
}
