return {
  "folke/snacks.nvim",
  keys = {
    -- 小写键由 FFF 负责，保留配置文件及 Git 文件入口。
    { "<leader>ff", false },
    { "<leader>fc", false },
    { "<leader>fg", false },
    { "<leader>fC", LazyVim.pick.config_files(), desc = "Find Config File" },
    { "<leader>fG", function() Snacks.picker.git_files() end, desc = "Find Git Files" },
    -- gd 是 Diffview 的快捷键前缀。
    { "<leader>gd", false },
    { "<leader>gdh", function() Snacks.picker.git_diff() end, desc = "Git Diff (hunks)" },
  },
  opts = function(_, opts)
    for _, item in ipairs(opts.dashboard.preset.keys) do
      if item.key == "p" and item.desc == "Projects" then
        item.key = "P"
      end
    end
    return vim.tbl_deep_extend("force", opts, {
      dashboard = { enabled = true },
      explorer = { enabled = false },
      picker = {
        enabled = true,
        sources = {
          projects = {
            patterns = {
              ".git", "_darcs", ".hg", ".bzr", ".svn", "package.json", "Makefile",
              "CMakeLists.txt", "CMakePresets.json", "pyproject.toml",
            },
          },
        },
      },
      indent = {
        enabled = true,
        animate = { enabled = false },
        scope = { enabled = false },
        chunk = { enabled = false },
      },
      notifier = { enabled = true, level = vim.log.levels.WARN, timeout = 3000, style = "compact" },
      bigfile = { enabled = true },
      quickfile = { enabled = true },
      words = { enabled = true },
      animate = { enabled = false },
      scroll = { enabled = false },
    })
  end,
}
