return {
  { "Mofiqul/vscode.nvim" },
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = { theme = "nord" },
      sections = { lualine_c = { { "filename", path = 1 } } },
    },
  },
}
