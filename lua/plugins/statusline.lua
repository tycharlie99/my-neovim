return {
  {
    "nvim-lualine/lualine.nvim",
    branch = "master",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      options = {
        globalstatus = false,
      },
      sections = {
        lualine_c = {
          { "filename", path = 1 },
        },
      },
    },
  },
}
