return {
  "saghen/blink.cmp",
  opts = {
    keymap = {
      preset = "super-tab", -- Tab 选中/snippet 跳转，符合 VSCode/Copilot 习惯
      ["<CR>"] = { "accept", "fallback" },
      ["<Tab>"] = {
        function(cmp)
          if cmp.snippet_active() then
            return cmp.accept()
          end
          return cmp.select_and_accept()
        end,
        "snippet_forward",
        function()
          local vt = package.loaded["minuet.virtualtext"]
          if vt and vt.action.is_visible() then
            vt.action.accept()
            return true
          end
        end,
        "fallback",
      },
    },
  },
}
