# 💤 My LazyVim

基于 [LazyVim](https://github.com/LazyVim/LazyVim) 的个人 Neovim 配置。

## 快捷键速查

> Leader 键 = `<Space>`。下表只列**自定义/插件**键位，LazyVim 默认键位见 [官方文档](https://www.lazyvim.org/keymaps)。

### 🔍 文件查找 / 搜索（FFF + Snacks Picker）

| 键 | 作用 |
| --- | --- |
| `<leader>ff` | FFFind 文件（fff.nvim，frecency 排序） |
| `<leader>fg` | 实时 grep（plain / regex / fuzzy / definition_only，`<S-Tab>` 切换） |
| `<leader>fz` | 模糊 grep |
| `<leader>fc` | 搜索当前光标下的单词 |
| `<leader>fC` | 搜索 Neovim 配置文件（Snacks Picker） |
| `<leader>fG` | 搜索 Git 文件（Snacks Picker） |
| `\\` | 跳转列表（Snacks Picker） |
| `<leader>ba` | Buffer 列表（Snacks Picker） |

### 🪟 Buffer / 窗口

| 键 | 作用 |
| --- | --- |
| `Q` | 关闭当前 buffer，保留窗口布局（替代原生重复宏键） |
| `L` | 下一个 buffer |
| `H` | 上一个 buffer |

### 编辑与搜索

| 键 | 作用 |
| --- | --- |
| `<leader>rw` | 输入替换文本，执行当前文件的整词替换并逐处确认 |
| `<C-d>` / `<C-u>` | 半页滚动并保持光标居中 |
| `n` / `N` | 下一个 / 上一个搜索结果并居中 |
| `jk` | 插入模式退出到普通模式 |
| `J` | 合并行并保持光标位置 |
| `x` | 删除字符但不覆盖寄存器 |
| 可视模式 `p` | 粘贴但不覆盖寄存器 |

### 🧰 高频编辑快捷键（LazyVim 默认）

这些键位来自 LazyVim 默认配置，不是本配置新增，但建议优先形成肌肉记忆。

| 键 | 作用 |
| --- | --- |
| `<C-s>` | 保存当前文件（普通、插入、可视、选择模式均可） |
| `<A-j>` / `<A-k>` | 当前行或选中代码向下 / 向上移动 |
| `>` / `<`（可视模式） | 增加 / 减少缩进并保持选区 |
| `gcc` | 注释 / 取消注释当前行 |
| `gc`（可视模式） | 注释 / 取消注释选中区域 |
| `gco` / `gcO` | 在下方 / 上方插入注释行 |
| `<Esc>` | 清除搜索高亮 |
| `<leader>bb` / `<leader>\`` | 切换到上一个 buffer |
| `<leader>bd` | 关闭当前 buffer |
| `<leader>bo` | 关闭其他 buffer |
| `<leader>bi` | 关闭不可见 buffer |
| `<leader>wm` | 最大化 / 恢复当前窗口 |
| `<leader>uz` | Zen 专注模式 |
| `<C-h/j/k/l>` | 在窗口之间移动 |
| `<C-Up/Down/Left/Right>` | 调整窗口大小 |

### 🧠 Vim 常用“神级操作”

这些是 Vim / Neovim 原生操作，不依赖插件或本配置；熟练后通常比继续增加快捷键更有收益。

#### 重复、修改与文本对象

| 操作 | 作用 |
| --- | --- |
| `.` | 重复上一次修改 |
| `ciw` | 修改当前单词 |
| `ci"` / `ci(` / `ci{` | 修改引号 / 小括号 / 大括号内部 |
| `di(` | 删除小括号内部内容 |
| `yi"` | 复制双引号内部内容 |
| `yap` | 复制整个段落 |
| `dap` | 删除整个段落 |
| `=ap` | 重新缩进当前段落 |
| `gg=G` | 重新缩进整个文件 |

#### 跳转、选区与窗口

| 操作 | 作用 |
| --- | --- |
| `gv` | 重新选中上一次选区 |
| `gi` | 回到上一次插入位置并进入插入模式 |
| `<C-o>` / `<C-i>` | 后退 / 前进跳转历史 |
| `<C-^>` | 切换到上一个文件 |
| `*` / `#` | 搜索当前单词 / 反向搜索当前单词 |
| `%` | 跳转到匹配的括号 |
| `zz` / `zt` / `zb` | 当前行居中 / 置顶 / 置底 |
| `ZZ` | 保存并关闭当前窗口 |
| `ZQ` | 放弃修改并关闭当前窗口 |

#### 数字和寄存器

| 操作 | 作用 |
| --- | --- |
| `<C-a>` / `<C-x>` | 当前光标下的数字增加 / 减少 |
| `"_x` | 删除字符但不写入寄存器 |
| `"_d{motion}` | 删除文本但不写入寄存器 |
| `"+y{motion}` | 显式复制到系统剪贴板 |

> `Q` 已被本配置用于关闭当前 buffer，因此不再执行 Vim 原生的重复宏功能；录制宏请使用 `qa`、`qb` 等寄存器。

### 💻 终端（Snacks Terminal）

每个目录和布局独立复用终端，切换工程不会复用上一个工程的根目录终端。

| 键 | 作用 |
| --- | --- |
| `<leader>to` | 默认开关（横向） |
| `<leader>tf` | 当前目录浮动终端，与 `<leader>fT` 共享会话 |
| `<leader>th` | 横向分屏（10 行） |
| `<leader>tv` | 纵向分屏（10 列） |
| `<leader>ft` / `<C-/>` | 项目根目录浮动终端 |
| `<leader>fT` | 当前目录浮动终端 |
| `<leader><Esc>` | 终端模式 → 普通模式 |

### 🤖 AI 助手

#### Codex CLI（Snacks 浮动终端）

普通模式下按 `<leader>ac` 或执行 `:Codex`，在项目根目录打开或隐藏 Codex。
每个项目独立复用会话。终端中先按 `<leader><Esc>` 回到普通模式，再按 `<leader>ac` 隐藏。

`<leader>aC` 编辑 `$CODEX_HOME/config.toml`（默认 `~/.codex/config.toml`）。
直接使用运行 Neovim 的主机上的 `codex` 命令、配置和登录状态，不同步到远程主机。

#### 代码补全（minuet-ai 走 Qwen + blink.cmp 弹窗）

| 键 | 作用 |
| --- | --- |
| `<Tab>` | **优先级链**：弹窗选中 → snippet 跳转 → 接受 ghost text → 缩进 |
| `<S-Tab>` | snippet 占位符往回跳 |
| `<CR>` | 选中弹窗当前项 |
| `<C-Space>` | 强制召唤补全弹窗 |
| `<C-n>` / `<C-p>` | 弹窗内上下移动 |
| `<C-l>` | 仅接受 ghost text 一行 |
| `<C-]>` / `<C-h>` | ghost text 切上/下一个候选 |
| `<C-g>` | 关闭 ghost text |
| `<C-e>` | 关闭弹窗 |

### ⚡ Flash 跳转

| 键 | 模式 | 作用 |
| --- | --- | --- |
| `s` | n/o/x | Flash jump |
| `S` | n/o/x | Flash treesitter |
| `r` | o | Remote Flash |
| `R` | o/x | Treesitter Search |
| `<C-s>` | c (命令行) | Toggle Flash 搜索 |

### 🔬 LSP / 诊断（原生诊断 + Snacks Picker）

| 键 | 作用 |
| --- | --- |
| `<space>ld` | 行内诊断 |
| `<space>cd` | 光标处诊断 |
| `<space>o` | 搜索当前文件的 LSP 符号（非侧边栏） |
| `]d` | 下一个诊断 |
| `[d` | 上一个诊断 |

### 📋 剪贴板

本地使用系统剪贴板。SSH 下普通 `y` / `p` 使用内部寄存器，以下显式复制快捷键使用原生 OSC52，需终端支持；从本机粘贴到 SSH 请使用终端的粘贴快捷键。

| 键 | 作用 |
| --- | --- |
| `<leader>c` (n) | `"+y` 复制到系统剪贴板 |
| `<leader>cc` (n) | `"+yy` 整行复制到系统剪贴板 |
| `<leader>yp` | 复制当前文件绝对路径 |
| `<leader>yr` | 复制当前文件相对项目路径 |
| `<leader>yn` | 复制当前文件名 |
| `<leader>yd` | 复制当前文件所在目录 |
| `<leader>yl` | 复制相对路径和行号 |

相对路径以 LazyVim 项目根目录为基准，根目录外的文件使用绝对路径。

### 🔔 通知

| 键 | 作用 |
| --- | --- |
| `<leader>un` | 清除 Snacks 通知 |
| `<leader>n` | Snacks 通知历史 |

### ⭐ LazyVim 常用默认键（精选）

> 完整列表见 <https://www.lazyvim.org/keymaps>。下表只挑日常高频。

#### 文件 / 项目

| 键 | 作用 |
| --- | --- |
| `<leader><space>` | 在项目根查找文件 |
| `<leader>,` | 切换 buffer |
| `<leader>/` | 项目内 grep（live） |
| `<leader>:` | 命令历史 |
| `<leader>e` | Neo-tree 文件树（项目根目录） |
| `<leader>E` | Neo-tree 文件树（当前目录） |
| `<leader>be` / `<leader>ge` | Neo-tree Buffer 树 / Git 状态树 |
| `<leader>fr` | 最近打开的文件 |
| `<leader>fp` / 启动页 `P` | Snacks Projects：切换目录并尝试恢复会话，无会话时打开文件选择器 |

#### 搜索（`<leader>s*`）

| 键 | 作用 |
| --- | --- |
| `<leader>sg` | live grep |
| `<leader>sw` | 搜索光标下的词 |
| `<leader>sb` | 当前 buffer 行搜索 |
| `<leader>sh` | help 搜索 |
| `<leader>sk` | 键位搜索 |
| `<leader>sc` | 搜索命令历史 |
| `<leader>sC` | 搜索可用命令 |
| `<leader>snh` | Noice 消息历史 |

#### Buffer / 窗口（`<leader>b*` / `<leader>w*`）

| 键 | 作用 |
| --- | --- |
| `<leader>bd` | 关闭 buffer |
| `<leader>bo` | 关闭其他 buffer |
| `<leader>w-` | 横向分屏 |
| `\|` (`<leader>\|`) | 纵向分屏 |
| `<leader>wd` | 关闭当前窗口 |
| `<C-h/j/k/l>` | 在窗口间移动 |
| `<C-Up/Down/Left/Right>` | 调整窗口大小 |
| `<leader>wm` | 最大化当前窗口 |

#### 代码 / LSP（`<leader>c*`）

| 键 | 作用 |
| --- | --- |
| `gd` | 跳到定义 |
| `gr` | 引用列表 |
| `gI` | 实现列表 |
| `gy` | 类型定义 |
| `K` | hover 文档 |
| `<leader>ca` | code action |
| `<leader>cf` | 格式化 |
| `<leader>cr` | rename |
| `<leader>cd` | 光标处诊断 |
| `<leader>cL` | 运行 CodeLens（LSP 支持时，可视模式仍可用 `<leader>cc`） |
| `<leader>ss` | 文档符号 |
| `]d` / `[d` | 下/上 一个诊断 |

#### Git（`<leader>g*`）

| 键 | 作用 |
| --- | --- |
| `<leader>gg` | LazyGit（项目根目录） |
| `<leader>gG` | LazyGit（cwd） |
| `<leader>gs` | Snacks Git 状态 |
| `<leader>gdh` | Snacks Git 差异块 |
| `<leader>gdo` / `<leader>gdc` | 打开 / 关闭 Diffview |
| `<leader>gdf` / `<leader>gdr` | 当前文件 / 仓库历史 |
| `<leader>gb` | git blame line |
| `]h` / `[h` | 下/上 一个 hunk |
| `<leader>ghs` | stage hunk |
| `<leader>ghr` | reset hunk |
| `<leader>ghp` | preview hunk |

#### UI 切换（`<leader>u*`）

| 键 | 作用 |
| --- | --- |
| `<leader>uf` | 切换自动格式化（全局） |
| `<leader>uF` | 切换自动格式化（当前 buffer） |
| `<leader>uw` | 切换软换行 |
| `<leader>uL` | 切换相对行号 |
| `<leader>ul` | 切换行号 |
| `<leader>ud` | 切换诊断 |
| `<leader>uh` | 切换 inlay hints |
| `<leader>us` | 切换拼写 |

#### 其他

| 键 | 作用 |
| --- | --- |
| `qq` / `<leader>qq` | 退出 Neovim，有未保存的修改时提示确认。`qq` 占用原本录制到 q 寄存器的按键，可改用 `qa` 录制到 a 寄存器。 |
| `<leader>qs` | 恢复会话 |
| `<leader>qS` | 选择会话 |
| `<leader>L` | 查看 LazyVim 更新日志 |
| `<leader>l` | 打开 Lazy 插件管理器 |

### 🐍 语言专用键位

#### Python（`lang.python` extra）

basedpyright + ruff(format/lint),装好后:

| 键 | 作用 |
| --- | --- |
| `<leader>cv` | 选择 venv（venv-selector） |
| `<leader>co` | organize imports（ruff） |
| `K` | 显示类型/文档 |
| `<leader>uh` | 切换 inlay hints（默认关闭） |

> 想跑测试/调试需另装 `lang.python` 之外的 extras（如 `dap.core`、`test.core`），当前未启用。

#### C/C++（`lang.clangd` extra）

| 键 | 作用 |
| --- | --- |
| `<leader>ch` | 在源文件 / 头文件之间切换 |
| `<leader>cR` | 重命名文件（LSP 支持时） |

#### JavaScript / TypeScript（`lang.typescript` extra）

使用 vtsls。JS、JSX、TS、TSX 文件在第 120 列显示参考线，不强制折行。

#### CMake（`lang.cmake` extra）

| 键 | 作用 |
| --- | --- |
| `:CMakeGenerate` | 生成构建系统 |
| `:CMakeBuild` | 构建 |
| `:CMakeRun` | 运行目标 |
| `:CMakeDebug` | 调试目标（需要 nvim-dap） |

> 这套是 cmake-tools.nvim 提供的命令，没绑默认键位。常用的话可以再加映射。

## 配置一览

### 主要插件

| 类别 | 插件 |
| --- | --- |
| 框架 | [LazyVim](https://github.com/LazyVim/LazyVim) |
| 主题 | [vscode.nvim](https://github.com/Mofiqul/vscode.nvim) |
| 文件树 / 项目 | [Neo-tree](https://github.com/nvim-neo-tree/neo-tree.nvim) / [Snacks Projects](https://github.com/folke/snacks.nvim) |
| 文件查找 | [fff.nvim](https://github.com/dmtrKovalenko/fff.nvim) + Snacks Picker |
| 跳转 | [flash.nvim](https://github.com/folke/flash.nvim) |
| LSP | [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) + 原生诊断 |
| Python LSP | basedpyright |
| 终端 | Snacks Terminal |
| 补全 | [blink.cmp](https://github.com/saghen/blink.cmp) + [minuet-ai](https://github.com/milanglacier/minuet-ai.nvim) |
| Git | LazyGit + Gitsigns + Diffview + Snacks Picker |
| 剪贴板 | 系统剪贴板 + Neovim 原生 OSC52 |
| 通知 | Snacks Notifier + [noice.nvim](https://github.com/folke/noice.nvim) |

### 环境变量（`~/.env` 自动加载）

启动时 `init.lua` 会读取 `~/.env`，将 `KEY=value` 形式注入 `vim.env`，支持 `export` 前缀和单/双引号。

| 变量 | 用途 |
| --- | --- |
| `QWEN_API_KEY` | Minuet 补全所需的 API 密钥 |
| `QWEN_BASE_URL` | HTTP(S) API 基址，不含 `/chat/completions` |
| `QWEN_MODEL` | 可选，默认 `Qwen3.6-Plus-DogFooding` |

缺少密钥或基址时不加载 Minuet，blink.cmp 仍可用。自动补全会将光标附近的代码发送到配置的服务，仅对普通 C、C++、CMake、Lua、Python、JS、JSX、TS、TSX 文件自动触发。Minuet 加载后，`<C-]>` / `<C-h>` 可切换候选或手动请求补全。

### SSH 远程编辑

默认情况下，`:connect` 会自动确认安装 Neovim，并将本地配置同步到远端 `~/.config/nvim-remote/`。它不会绕过 SSH 自身的主机验证或身份认证。

如需恢复原生确认，在 `lua/config/options.lua` 中设置：

```lua
vim.g.remote_ssh_auto_confirm = false
```

当前会话可执行 `:lua vim.g.remote_ssh_auto_confirm = false` 临时关闭，改为 `true` 即可重新开启。开关从下次连接生效。

仅在 Neovim 0.13.x 且提示完整匹配时自动选择 Yes，不主动选择 Update Nvim。其他版本或提示仍走原生流程。开启时对所有 SSH 主机生效，连接前请确认目标主机，并备份远端独有的配置修改。

### 维护

插件自动检查已关闭。用 `:Lazy check` 查看更新，按需执行 `:Lazy update`。验证常用工作流后，将 `lazy-lock.json` 与配置一起提交。换机或回退时，使用 `:Lazy restore` 恢复锁定版本。

通过 `:Mason` 管理语言服务器等工具，使用 `:TSUpdate` 更新 Tree-sitter 解析器。

### 已禁用（保留代码）

| 文件 | 状态 | 原因 |
| --- | --- | --- |
| `plugins/avante.lua` | `if true then return {} end` | 当前未启用 |

## 目录结构

```
~/.config/nvim/                    # 软链接 → nvim-config/
~/.config/nvim-config/
├── init.lua                       # 入口：加载 ~/.env、bootstrap lazy
├── lazyvim.json                   # LazyVim extras 选择
├── lazy-lock.json                 # 插件版本锁
├── lua/
│   ├── config/
│   │   ├── lazy.lua               # lazy.nvim 启动配置
│   │   ├── options.lua            # vim.opt / vim.g 全局选项
│   │   ├── keymaps.lua            # 自定义键位
│   │   ├── remote_ssh.lua         # :connect 自动确认
│   │   └── autocmds.lua           # 自动命令（当前为空）
│   └── plugins/                   # 每个插件一个文件
└── after/ftplugin/
    ├── javascript.vim             # JS / JSX 参考线
    └── typescript.vim             # TS / TSX 参考线
```
