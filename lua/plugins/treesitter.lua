return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install({
        "c",
        "cpp",
        "go",
        "lua",
        "python",
        "bash",
        "zsh",
        "html",
        "css",
        "javascript",
        "typescript",
        "gitignore",
        "json",
        "yaml",
        "markdown",
        "markdown_inline",
      })
    end,
  },
}
