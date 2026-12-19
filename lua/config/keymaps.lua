local function opts(desc)
  return {
    desc = desc,
    noremap = true,
    silent = true,
    nowait = true
  }
end

vim.keymap.set("n", "zM", function()
  if vim.api.nvim_get_option_value("foldlevel", { scope = "local" }) == 0 then
    vim.opt.foldlevel = 99
  else
    vim.opt.foldlevel = 0
  end
end, opts("Toggle all folds"))

-- buffer
vim.keymap.set('n', "<leader>bj", ':bprevious<CR>', opts("Previous buffer"))
vim.keymap.set('n', "<leader>bk", ':bnext<CR>', opts("Next buffer"))
vim.keymap.set('n', "<leader>bc", ':bd<CR>', opts("Close buffer"))

-- move line
vim.keymap.set("n", "<M-j>", ":m .+1<CR>", opts("Move line down"))
vim.keymap.set("n", "<M-k>", ":m .-2<CR>", opts("Move line up"))

-- turn off search highlight
vim.keymap.set("n", "<leader>h", ":noh<CR>", opts("Disable highlight"))

-- navigate cursor in insert mode
vim.keymap.set("i", "<C-j>", "<Down>", opts("Down"))
vim.keymap.set("i", "<C-k>", "<Up>", opts("Up"))
vim.keymap.set("i", "<C-h>", "<Left>", opts("Left"))
vim.keymap.set("i", "<C-l>", "<Right>", opts("Right"))
vim.keymap.set("i", "<C-d>", "<Bs>", opts("Backspace"))

-- comment
vim.keymap.set("n", "<leader>/", "gcc", { desc = "Toggle the comment", remap = true})
vim.keymap.set("v", "<leader>/", "gc", { desc = "Toggle the comment", remap = true})

-- window
local window = require("utils.window")
for key, desc in pairs(window.resize_keys) do
  vim.keymap.set("n", "<C-w>" .. key, function()
    window.resize(key)
  end, opts(desc))
end

vim.keymap.set("n", "<C-w>\\", ":vsplit<CR>", opts("Split window vertical"))
vim.keymap.set("n", "<C-w>-", ":split<CR>", opts("Split window horizontal"))
vim.keymap.set("n", "<C-w>m", window.toggle_maximize, opts("Toggle Maximize Window"))
