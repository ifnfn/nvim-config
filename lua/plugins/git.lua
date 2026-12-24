return {
  {
    "lewis6991/gitsigns.nvim",
    opts = function(_, opts)
      if vim.fn.has("mac") ~= 1 then
        return
      end
      -- 避免退出时同步停止 .git 目录监听；从外部 Git 工具返回后刷新。
      opts.watch_gitdir = { enable = false }
      vim.api.nvim_create_autocmd({ "FocusGained", "TermClose" }, {
        group = vim.api.nvim_create_augroup("GitSignsRefreshOnReturn", { clear = true }),
        callback = function()
          if vim.v.exiting == vim.NIL then
            require("gitsigns").refresh()
          end
        end,
      })
    end,
  },
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles" },
    keys = {
      { "<leader>gdo", "<cmd>DiffviewOpen<cr>",          desc = "Diffview Open" },
      { "<leader>gdc", "<cmd>DiffviewClose<cr>",         desc = "Diffview Close" },
      { "<leader>gdf", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview File History" },
      { "<leader>gdr", "<cmd>DiffviewFileHistory<cr>",   desc = "Diffview Repo History" },
    },
    init = function()
      vim.opt.diffopt:append("linematch:60")
      vim.opt.diffopt:append("algorithm:histogram")
      vim.opt.fillchars:append({ diff = "╱" })

      local function set_diff_hl()
        vim.api.nvim_set_hl(0, "DiffDelete",            { fg = "#3a2a2a", bg = "NONE" })
        vim.api.nvim_set_hl(0, "DiffviewDiffDelete",    { fg = "#3a2a2a", bg = "NONE" })
        vim.api.nvim_set_hl(0, "DiffviewDiffDeleteDim", { fg = "#3a2a2a", bg = "NONE" })
        vim.api.nvim_set_hl(0, "DiffAdd",               { bg = "#1f2e1f" })
        vim.api.nvim_set_hl(0, "DiffChange",            { bg = "#1f2a3a" })
        vim.api.nvim_set_hl(0, "DiffText",              { bg = "#2f4a6a" })
      end
      set_diff_hl()
      vim.api.nvim_create_autocmd("ColorScheme", { callback = set_diff_hl })
    end,
    opts = {
      enhanced_diff_hl = true,
      view = {
        default = { winbar_info = false },
        merge_tool = { layout = "diff3_mixed", disable_diagnostics = true },
      },
      hooks = {
        diff_buf_win_enter = function(_, _, ctx)
          if ctx.layout_name:match("^diff2") then
            if ctx.symbol == "a" then
              vim.opt_local.winhl = table.concat({
                "DiffAdd:DiffviewDiffAddAsDelete",
                "DiffDelete:DiffviewDiffDelete",
              }, ",")
            elseif ctx.symbol == "b" then
              vim.opt_local.winhl = table.concat({
                "DiffDelete:DiffviewDiffDelete",
              }, ",")
            end
          end
        end,
      },
    },
  },
}
