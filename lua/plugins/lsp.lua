return {
  {
    "neovim/nvim-lspconfig",
    version = "^2.2.0",
    lazy = true, -- Loaded by mason-lspconfig on the first file.
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      vim.keymap.set("n", "<leader>df", function()
        if vim.bo.filetype == "lua" then
          local formatters = vim.lsp.get_clients({ bufnr = 0, method = "textDocument/formatting", name = "null-ls" })
          -- Mason may still be installing StyLua on the first launch.
          local use_stylua = #formatters > 0 and vim.fn.executable("stylua") == 1
          return vim.lsp.buf.format({ name = use_stylua and "null-ls" or "lua_ls" })
        end
        vim.lsp.buf.format()
      end, { desc = "Format document", silent = true })

      vim.diagnostic.config({
        virtual_text = false,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
        float = {
          border = "rounded",
        },
      })

      -- Keep native gD for file-local searches. Enable this if we often need
      -- to jump directly to declarations in C/C++ headers across files.
      -- vim.api.nvim_create_autocmd("LspAttach", {
      --   callback = function(args)
      --     vim.keymap.set("n", "gD", vim.lsp.buf.declaration, {
      --       buffer = args.buf, desc = "Go to declaration", silent = true,
      --     })
      --   end,
      -- })

      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--cross-file-rename",
        },
      })
    end,
  },
}
