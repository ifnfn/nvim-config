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
        "javascript",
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
    "hiphish/rainbow-delimiters.nvim",
    event = "LazyFile",
  },
}
