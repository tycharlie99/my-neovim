local M = {}

local resize_shift = 5
local resize_timeout = 500

local function has_vertical_neighbor()
  local current = vim.fn.winnr()
  return vim.fn.winnr("j") ~= current or vim.fn.winnr("k") ~= current
end

local function resize_win(key)
  local amount = vim.v.count > 0 and vim.v.count or resize_shift
  -- Without a split above or below, a height change can resize the command line.
  if (key == "-" or key == "+") and not has_vertical_neighbor() then
    return
  end
  vim.cmd(amount .. "wincmd " .. key)
end

M.resize_keys = {
  ["<"] = "Decrease window width",
  [">"] = "Increase window width",
  ["-"] = "Decrease window height",
  ["+"] = "Increase window height",
}

local resize_sessions = {}

local function finish_resize(buf, session)
  resize_sessions[buf] = nil
  if not vim.api.nvim_buf_is_loaded(buf) then
    return
  end

  vim.api.nvim_buf_call(buf, function()
    for key, callback in pairs(session.callbacks) do
      -- Leave mappings installed by other code during the timeout alone.
      if vim.fn.maparg(key, "n", false, true).callback == callback then
        vim.keymap.del("n", key, { buffer = buf })
        if session.saved[key] then
          vim.fn.mapset("n", false, session.saved[key])
        end
      end
    end
  end)
end

vim.api.nvim_create_autocmd("BufLeave", {
  group = vim.api.nvim_create_augroup("UserResize", { clear = true }),
  callback = function(event)
    local session = resize_sessions[event.buf]
    if session then
      finish_resize(event.buf, session)
    end
  end,
})

function M.resize(key)
  if vim.api.nvim_win_get_config(0).relative ~= "" then
    return
  end
  resize_win(key)

  local buf = vim.api.nvim_get_current_buf()
  local session = resize_sessions[buf]
  if session then
    if not session.timer:is_closing() then
      session.timer:close()
    end
  else
    session = { saved = {}, callbacks = {} }
    resize_sessions[buf] = session
    for direction in pairs(M.resize_keys) do
      local original = vim.fn.maparg(direction, "n", false, true)
      if original.buffer == 1 then
        session.saved[direction] = original
      end
      session.callbacks[direction] = function()
        M.resize(direction)
      end
      vim.keymap.set("n", direction, session.callbacks[direction], { buffer = buf, silent = true })
    end
  end

  local timer
  timer = vim.defer_fn(function()
    if resize_sessions[buf] == session and session.timer == timer then
      finish_resize(buf, session)
    end
  end, resize_timeout)
  session.timer = timer
end

function M.toggle_maximize()
  if vim.api.nvim_win_get_config(0).relative ~= "" then
    return
  end

  local layout = vim.fn.winlayout()
  local saved = vim.t.maximized_layout
  vim.t.maximized_layout = nil

  -- winrestcmd uses window numbers, so only replay it for the same split tree.
  if saved and vim.deep_equal(saved.layout, layout) then
    vim.cmd(saved.restore)
  elseif layout[1] ~= "leaf" then
    vim.t.maximized_layout = { layout = layout, restore = vim.fn.winrestcmd() }
    vim.cmd("wincmd _")
    vim.cmd("wincmd |")
  end
end

return M
