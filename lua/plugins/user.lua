return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = LazyVim.dedup(vim.list_extend(opts.ensure_installed, {
        "python",
        "cpp",
        "c",
        "lua",
        "cmake",
        "yaml",
        "json",
      }))
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter-context",
    event = "LazyFile",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      require("treesitter-context").setup()
    end
  },
  {
    "ibhagwan/fzf-lua",
    keys = {
      -- 小写键交给 FFF，保留原来的配置文件和 Git 文件搜索。
      { "<leader>ff", false },
      { "<leader>fc", false },
      { "<leader>fg", false },
      { "<leader>fC", LazyVim.pick.config_files(), desc = "Find Config File" },
      { "<leader>fG", "<cmd>FzfLua git_files<cr>", desc = "Find Git Files" },
    },
  },
  {
    "hiphish/rainbow-delimiters.nvim",
    event = "LazyFile",
  },
}
