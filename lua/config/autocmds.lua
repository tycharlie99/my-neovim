local filetype_indents = {
  c = { width = 2, use_spaces = true },
  cpp = { width = 2, use_spaces = true },
  lua = { width = 2, use_spaces = true },
  make = { width = 4, use_spaces = false },
  go = { width = 4, use_spaces = false },
}

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserIndentation", { clear = true }),
  pattern = vim.tbl_keys(filetype_indents),
  callback = function(event)
    local indent = filetype_indents[event.match]
    vim.opt_local.expandtab = indent.use_spaces
    vim.opt_local.tabstop = indent.width
    vim.opt_local.shiftwidth = indent.width
    vim.opt_local.softtabstop = indent.width

    if indent.use_spaces then
      vim.opt_local.listchars = { eol = "↴", trail = "·", tab = ">-" }
    else
      vim.opt_local.listchars = { eol = "↴", space = "·", tab = "  " }
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitterHighlight", { clear = true }),
  callback = function(event)
    -- A parser may be unavailable or still installing.
    pcall(vim.treesitter.start, event.buf)
  end,
})
