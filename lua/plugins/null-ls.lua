return {
  {
    "nvimtools/none-ls.nvim",
    lazy = true, -- Loaded by mason-null-ls on the first file.
    branch = "main",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "mason-org/mason.nvim",
    },
    main = "null-ls",
    opts = function()
      return {
        sources = {
          require("null-ls").builtins.formatting.stylua,
        },
      }
    end,
  },
}
