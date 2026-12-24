local map = vim.keymap.set

map("n", "qq", "<cmd>confirm qa<cr>", { desc = "Quit All" })
map("i", "jk", "<Esc>", { desc = "Exit Insert Mode" })
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll Down Centered" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll Up Centered" })
map("n", "n", "'Nn'[v:searchforward] .. 'zvzz'", { expr = true, desc = "Next Search Result" })
map("n", "N", "'nN'[v:searchforward] .. 'zvzz'", { expr = true, desc = "Previous Search Result" })
map("n", "J", function()
  local cursor = vim.api.nvim_win_get_cursor(0)
  vim.cmd.normal({ vim.v.count1 .. "J", bang = true })
  vim.api.nvim_win_set_cursor(0, cursor)
end, { desc = "Join Lines (Keep Cursor)" })
map("n", "x", '"_x', { desc = "Delete Character (Keep Register)" })
map("x", "p", "P", { desc = "Paste (Keep Register)" })
map("n", "Q", function()
  Snacks.bufdelete()
end, { desc = "Close Buffer" })
map("n", "L", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "H", "<cmd>bprevious<cr>", { desc = "Previous Buffer" })
map("n", "\\\\", function() Snacks.picker.jumps() end, { desc = "Jump List" })
map("n", "<leader>ba", function() Snacks.picker.buffers() end, { desc = "Buffer List" })

map("n", "<leader>c", '"+y', { desc = "Copy to Clipboard" })
map("n", "<leader>cc", '"+yy', { desc = "Copy Line to Clipboard" })

local function copy_path(key, desc, transform)
  map("n", "<leader>y" .. key, function()
    local file = vim.api.nvim_buf_get_name(0)
    if file == "" or vim.bo.buftype ~= "" then
      vim.notify("当前 buffer 没有关联普通文件", vim.log.levels.WARN)
      return
    end
    vim.fn.setreg("+", transform and transform(file) or file, "c")
  end, { desc = desc })
end

local function relative_file(file)
  return vim.fs.relpath(LazyVim.root(), file) or file
end

copy_path("p", "Copy Absolute Path")
copy_path("r", "Copy Relative Path", relative_file)
copy_path("n", "Copy File Name", vim.fs.basename)
copy_path("d", "Copy Directory", vim.fs.dirname)
copy_path("l", "Copy Path and Line", function(file)
  return relative_file(file) .. ":" .. vim.fn.line(".")
end)

map("n", "<leader>rw", function()
  local word = vim.fn.expand("<cword>")
  if vim.fn.matchstr(word, [[^\k\+$]]) == "" then
    vim.notify("光标下没有可替换的单词", vim.log.levels.WARN)
    return
  end
  vim.ui.input({ prompt = ("Replace %q with: "):format(word) }, function(replacement)
    if replacement == nil then
      return
    end
    local pattern = vim.fn.escape(word, [[\/]])
    local value = vim.fn.escape(replacement, [[\/&~]])
    vim.cmd(("%s/\\C\\V\\<%s\\>/%s/gc"):format(pattern, value))
  end)
end, { desc = "Replace Current Word" })

-- Snacks 按 cwd 和编号复用终端，布局使用不同编号以免互相覆盖。
local function terminal(opts)
  return function()
    local cmd = opts.cmd
    if cmd and vim.fn.executable(cmd[1]) == 0 then
      vim.notify("找不到可执行文件：" .. cmd[1], vim.log.levels.ERROR)
      return
    end
    local current = vim.b.snacks_terminal
    local cwd = current and current.id == opts.id and current.cwd or (opts.root and LazyVim.root() or vim.fn.getcwd())
    local term = Snacks.terminal.toggle(cmd, { cwd = cwd, count = opts.id, win = opts.win })
    -- ExitPre 中关闭当前窗口会中断 :qa；仅对本配置创建的终端交由 Neovim 退出时清理。
    if term and term.augroup then
      vim.api.nvim_clear_autocmds({ group = term.augroup, event = "ExitPre" })
    end
  end
end

local root_terminal = terminal({ id = 101, root = true, win = { position = "float" } })
local cwd_terminal = terminal({ id = 102, win = { position = "float" } })
local bottom_terminal = terminal({ id = 103, win = { position = "bottom", height = 0.3 } })
local horizontal_terminal = terminal({ id = 105, win = { position = "bottom", height = 10 } })
local vertical_terminal = terminal({ id = 106, win = { position = "right", width = 10 } })

map("n", "<leader>ft", root_terminal, { desc = "Terminal (Root Dir)" })
map("n", "<leader>fT", cwd_terminal, { desc = "Terminal (cwd)" })
for _, key in ipairs({ "<C-/>", "<C-_>" }) do
  map({ "n", "t" }, key, root_terminal, { desc = "Terminal (Root Dir)" })
end
map({ "n", "t" }, "<leader>to", bottom_terminal, { desc = "Toggle Terminal" })
map("n", "<leader>tf", cwd_terminal, { desc = "Float Terminal" })
map("n", "<leader>th", horizontal_terminal, { desc = "Horizontal Terminal" })
map("n", "<leader>tv", vertical_terminal, { desc = "Vertical Terminal" })
map("t", "<leader><Esc>", "<C-\\><C-n>", { desc = "Terminal Normal Mode" })

local codex = terminal({ id = 107, root = true, win = { position = "float" }, cmd = { "codex" } })
vim.api.nvim_create_user_command("Codex", codex, { desc = "Toggle Codex (Root Dir)" })
map("n", "<leader>ac", codex, { desc = "Toggle Codex (Root Dir)" })
map("n", "<leader>aC", function()
  local home = vim.env.CODEX_HOME or vim.fn.expand("~/.codex")
  vim.cmd.edit(vim.fn.fnameescape(vim.fs.joinpath(home, "config.toml")))
end, { desc = "Edit Codex Config" })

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
