return {
  {
    "brenoprata10/nvim-highlight-colors",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },
  {
    "lukas-reineke/indent-blankline.nvim",
    event = { "BufReadPre", "BufNewFile" },
    version = "^3.9.0",
    main = "ibl",
    opts = {
      indent = {
        char = "▏",
      },
      scope = {
        show_exact_scope = true,
      },
    },
  },
}
