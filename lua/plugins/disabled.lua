return {
  -- 主题：使用 vscode.nvim
  { "folke/tokyonight.nvim", enabled = false },
  { "catppuccin/nvim", name = "catppuccin", enabled = false },

  -- 界面：使用 Snacks Picker 查询 Buffer 和诊断
  { "akinsho/bufferline.nvim", enabled = false },
  { "folke/trouble.nvim", enabled = false },

  -- 编辑：不加载预设代码片段和标签补全
  { "rafamadriz/friendly-snippets", enabled = false },
  { "windwp/nvim-ts-autotag", enabled = false },

  -- 使用 LSP 诊断和普通文本搜索
  { "mfussenegger/nvim-lint", enabled = false },
  { "folke/todo-comments.nvim", enabled = false },
}
