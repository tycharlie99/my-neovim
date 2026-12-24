local function opts(desc)
  return {
    desc = desc,
    noremap = true,
    silent = true,
    nowait = true
  }
end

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

-- window
local window = require("utils.window")
for key, desc in pairs(window.resize_keys) do
  vim.keymap.set("n", "<C-w>" .. key, function()
    window.resize(key)
  end, opts(desc))
end

vim.keymap.set("n", "<C-w>m", window.toggle_maximize, opts("Toggle Maximize Window"))
