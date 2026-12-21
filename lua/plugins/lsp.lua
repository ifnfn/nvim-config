-- add pyright to lspconfig
return {
  {
    "neovim/nvim-lspconfig",
    ---@class PluginLspOpts
    opts = {
      inlay_hints = {
        enabled = false,
      },
      ---@type lspconfig.options
      servers = {
        ["*"] = {
          keys = {
            -- 普通模式的 <leader>cc 留给剪贴板，保留可视模式的 CodeLens。
            { "<leader>cc", false, mode = "n" },
            { "<leader>cL", vim.lsp.codelens.run, desc = "Run CodeLens", has = "codeLens" },
          },
        },
        clangd = {},
        basedpyright = {
          settings = {
            basedpyright = {
              analysis = {
                typeCheckingMode = "standard", -- off | basic | standard | strict | all
                autoImportCompletions = true,
                diagnosticMode = "openFilesOnly", -- 仅分析当前打开的文件，省 CPU
                useLibraryCodeForTypes = true,
              },
            },
          },
        },
      },
      diagnostics = {
        underline = false,
        update_in_insert = false,
        virtual_text = false,
        -- virtual_text = {
        --     spacing = 4,
        --     source = "if_many",
        --     prefix = "●",
        --     -- this will set set the prefix to a function that returns the diagnostics icon based on the severity
        --     -- this only works on a recent 0.10.0 build. Will be set to "●" when not supported
        --     -- prefix = "icons",
        --   },

        severity_sort = true,
        -- signs = false,
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = LazyVim.config.icons.diagnostics.Error,
            [vim.diagnostic.severity.WARN] = LazyVim.config.icons.diagnostics.Warn,
            [vim.diagnostic.severity.HINT] = LazyVim.config.icons.diagnostics.Hint,
            [vim.diagnostic.severity.INFO] = LazyVim.config.icons.diagnostics.Info,
          },
        },
      }
    },
  },
}
