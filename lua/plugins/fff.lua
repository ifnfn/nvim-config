return {
  "dmtrKovalenko/fff.nvim",
  build = function()
    require("fff.download").download_or_build_binary()
  end,
  lazy = false, -- FFF 在 UIEnter 后自行初始化索引
  opts = {},
  keys = {
    { "<leader>ff", function() require("fff").find_files() end, desc = "FFFind files" },
    { "<leader>fg", function() require("fff").live_grep() end, desc = "FFF Live Grep" },
    {
      "<leader>fz",
      function() require("fff").live_grep({ grep = { modes = { "fuzzy", "plain" } } }) end,
      desc = "FFF Fuzzy Grep",
    },
    {
      "<leader>fc",
      function() require("fff").live_grep({ query = vim.fn.expand("<cword>") }) end,
      desc = "Search current word",
    },
  },
}
