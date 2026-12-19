return {
  {
    "cpea2506/one_monokai.nvim",
    version = "^2.5.0",
    lazy = false,
    priority = 1000,
    opts = {
      -- it will use the original terminal themes
      transparent = true,
      highlight = function(colors)
        return {
          Comment = { fg = colors.gray, italic = true },
        }
      end,
      italics = false,
    },
  },
}
