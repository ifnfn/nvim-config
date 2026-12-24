local filetypes = { "c", "cpp", "cmake", "lua", "python", "javascript", "javascriptreact", "typescript", "typescriptreact" }

return {
  "milanglacier/minuet-ai.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  ft = filetypes,
  cond = function()
    return (vim.env.QWEN_API_KEY or ""):find("%S") ~= nil
      and (vim.env.QWEN_BASE_URL or ""):match("^https?://[^/%s?#]+[^%s?#]*$") ~= nil
  end,
  config = function()
    local base_url = vim.env.QWEN_BASE_URL:gsub("/+$", "")
    require("minuet").setup({
      provider = "openai_compatible",
      notify = "error", -- 仅在出错时提示，避免每次请求都弹
      n_completions = 1,
      context_window = 512,
      virtualtext = {
        auto_trigger_ft = filetypes,
        keymap = {
          accept_line = "<C-l>", -- 仅接受一行
          prev = "<C-h>",        -- 上一个候选
          next = "<C-]>",        -- 下一个候选
          dismiss = "<C-g>",     -- 取消
        },
      },
      provider_options = {
        openai_compatible = {
          api_key = "QWEN_API_KEY",
          end_point = base_url .. "/chat/completions",
          model = vim.env.QWEN_MODEL or "Qwen3.6-Plus-DogFooding",
          name = "Qwen",
          optional = {
            max_tokens = 256,
          },
        },
      },
    })

    -- Minuet 只会设置开启标记；同一 buffer 改成非代码类型时也要清除。
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(ev)
        if not vim.tbl_contains(filetypes, ev.match) or vim.bo[ev.buf].buftype ~= "" then
          vim.b[ev.buf].minuet_virtual_text_auto_trigger = false
        end
      end,
    })
  end,
}
