-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
local opt = vim.opt
local g = vim.g

-- 当前机器没有安装 pynvim，Neovim 每次打开 Python 文件时会逐个探测
-- Python 解释器。禁用未使用的 Python provider，避免这段启动开销。
-- 这不影响 basedpyright、Treesitter、blink.cmp 或运行 Python 程序。
g.loaded_python3_provider = 0

opt.spell = false

g.lazyvim_picker = "snacks"
g.lazyvim_explorer = "neo-tree"
g.lazyvim_python_lsp = "basedpyright"
-- :connect 自动确认安装 Nvim 和同步远端 nvim-remote 配置。
-- 设为 false 可恢复原生确认。
g.remote_ssh_auto_confirm = true

-- Global Settings --
-- 高亮光标行
opt.cursorline = true

-- 文件在外部加载时，重新打开文件
opt.autoread = true

-- 显示文件名在终端标题
opt.title = true
-- 不生成交换文件和备份文件
opt.swapfile = false
opt.backup = false

-- 更新时间
opt.updatetime = 50
-- 持久化撤销历史
opt.undofile = true
-- 撤销文件保存路径
opt.undodir = vim.fn.expand('$HOME/.local/share/nvim/undo')
-- 加载启用时，当前目录的.vimrc or .exrc
opt.exrc = true
-- 开启软换行
opt.wrap = true
-- 自动补全不自动选中
opt.completeopt = "menu,menuone,noselect,noinsert"
-- 搜索时高亮
opt.hlsearch = true

-- 搜索词包含大写字母时区分大小写
opt.ignorecase = true
opt.smartcase = true

--配置搜索时自动完成选项
-- opt.completeopt = { "menuone", "noselect" }
-- terminal --
-- opt.wildmenu = true

-- 行号--
opt.number = true
opt.relativenumber = false

-- SSH 下仅显式复制走 OSC52，普通 p 不向终端请求读取剪贴板。
if vim.env.SSH_CONNECTION or vim.env.SSH_TTY then
  g.clipboard = "osc52"
  opt.clipboard = ""
else
  opt.clipboard = "unnamedplus"
end

-- Buffer Settings --
-- buffer.fileenconding = "utf-8"

-- mouse --
opt.mouse = "a"

-- 默认关闭自动格式化，保留 LazyVim 的全局及 buffer 级开关
g.autoformat = false

-- color --
opt.termguicolors = true
opt.signcolumn = "yes"

-- status --
-- 设置为false配合插件使用
opt.showmode = false

-- split --
opt.splitright = true
opt.splitbelow = true

-- 设置回退键的行为，允许删除缩进，空格，行首字符
opt.backspace = { "indent", "eol", "start" }
-- 自动转行
-- opt.textwidth = 80

-- tabline --
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.shiftround = true
opt.autoindent = true
opt.smartindent = true
