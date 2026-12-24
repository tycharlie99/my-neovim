return {
  {
    "nvim-tree/nvim-tree.lua",
    version = "^1.12.0",
    -- Load before netrw when starting Neovim with a directory.
    lazy = vim.fn.isdirectory(vim.fn.argv(0) or "") == 0,
    cmd = {
      "NvimTreeOpen", "NvimTreeClose", "NvimTreeToggle", "NvimTreeFocus",
      "NvimTreeRefresh", "NvimTreeClipboard", "NvimTreeFindFile", "NvimTreeFindFileToggle",
      "NvimTreeResize", "NvimTreeCollapse", "NvimTreeCollapseKeepBuffers", "NvimTreeHiTest",
    },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file explorer", silent = true, nowait = true },
    },
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      filters = {
        custom = {
          "^\\.git$",
        },
      },
    },
  },
}
