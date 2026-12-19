return {
  {
    "mason-org/mason.nvim",
    version = "^2.0.0",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    version = "^2.0.0",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "lua_ls",
        "clangd",
        "ruff",
        "pyright",
        "gopls",
        "marksman",
        "jsonls",
        "yamlls",
        "html",
        "cssls",
        "ts_ls",
      },
    },
  },
  {
    "jay-babu/mason-null-ls.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "nvimtools/none-ls.nvim",
    },
    opts = {
      ensure_installed = { "stylua" },
    },
  },
}
