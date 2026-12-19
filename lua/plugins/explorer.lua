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
    config = function()
      local function on_attach(bufnr)
        local api = require("nvim-tree.api")

        local function opts(desc)
          return {
            desc = "nvim-tree: " .. desc,
            buffer = bufnr,
            noremap = true,
            silent = true,
            nowait = true
          }
        end

        api.config.mappings.default_on_attach(bufnr)

        vim.keymap.set("n", "C", api.tree.change_root_to_node, opts("CD"))
        vim.keymap.set("n", "v", api.node.open.vertical, opts("Open: Vertical Split"))
        vim.keymap.set("n", "h", api.node.open.horizontal, opts("Open: Horizontal Split"))
      end

      require("nvim-tree").setup({
        on_attach = on_attach,
        filters = {
          git_ignored = false,
          dotfiles = false,
          custom = {
            "^\\.git$", -- only hide the .git directory
            "node_modules",
            ".cache",
            ".DS_Store",
          },
        },
      })
    end,
  },
}
