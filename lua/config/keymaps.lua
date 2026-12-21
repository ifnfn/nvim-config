local map = vim.keymap.set

map("n", "L", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "H", "<cmd>bprevious<cr>", { desc = "Previous Buffer" })
map("n", "\\\\", function() Snacks.picker.jumps() end, { desc = "Jump List" })
map("n", "<leader>ba", function() Snacks.picker.buffers() end, { desc = "Buffer List" })

map("n", "<leader>c", '"+y', { desc = "Copy to Clipboard" })
map("n", "<leader>cc", '"+yy', { desc = "Copy Line to Clipboard" })

-- Snacks 按 cwd 和编号复用终端，布局使用不同编号以免互相覆盖。
local function terminal(id, win, root)
  return function()
    local current = vim.b.snacks_terminal
    local cwd = current and current.id == id and current.cwd or (root and LazyVim.root() or vim.fn.getcwd())
    local term = Snacks.terminal.toggle(nil, { cwd = cwd, count = id, win = win })
    -- ExitPre 中关闭当前窗口会中断 :qa；仅对本配置创建的终端交由 Neovim 退出时清理。
    if term and term.augroup then
      vim.api.nvim_clear_autocmds({ group = term.augroup, event = "ExitPre" })
    end
  end
end

local root_terminal = terminal(101, { position = "float" }, true)
map("n", "<leader>ft", root_terminal, { desc = "Terminal (Root Dir)" })
local cwd_terminal = terminal(102, { position = "float" })
map("n", "<leader>fT", cwd_terminal, { desc = "Terminal (cwd)" })
for _, key in ipairs({ "<C-/>", "<C-_>" }) do
  map({ "n", "t" }, key, root_terminal, { desc = "Terminal (Root Dir)" })
end
map({ "n", "t" }, "<leader>to", terminal(103, { position = "bottom", height = 0.3 }), { desc = "Toggle Terminal" })
map("n", "<leader>tf", cwd_terminal, { desc = "Float Terminal" })
map("n", "<leader>th", terminal(105, { position = "bottom", height = 10 }), { desc = "Horizontal Terminal" })
map("n", "<leader>tv", terminal(106, { position = "right", width = 10 }), { desc = "Vertical Terminal" })
map("t", "<leader><Esc>", "<C-\\><C-n>", { desc = "Terminal Normal Mode" })

map("n", "<leader>ld", function()
  vim.diagnostic.open_float({ scope = "line" })
end, { desc = "Line Diagnostics" })
map("n", "<leader>cd", function()
  vim.diagnostic.open_float({ scope = "cursor" })
end, { desc = "Cursor Diagnostics" })
map("n", "<leader>o", function() Snacks.picker.lsp_symbols() end, { desc = "Document Symbols" })
map("n", "]d", function()
  vim.diagnostic.jump({ count = vim.v.count1, float = true })
end, { desc = "Next Diagnostic" })
map("n", "[d", function()
  vim.diagnostic.jump({ count = -vim.v.count1, float = true })
end, { desc = "Previous Diagnostic" })
