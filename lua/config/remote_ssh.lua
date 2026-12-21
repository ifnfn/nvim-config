-- Neovim 0.13 的 :connect 没有免确认选项。所有 SSH 主机均允许安装
-- Nvim 并覆盖远端 ~/.config/nvim-remote/，不改变 SSH 自身的验证。
local ok, ssh = pcall(require, "vim.net._ssh")
if not ok or type(ssh.connect) ~= "function" then
  return
end

local connect = ssh.connect
ssh.connect = function(uri, chan)
  local confirm = vim.fn.confirm
  vim.fn.confirm = function(message, choices, ...)
    -- 在真正开始连接之前恢复，避免影响后续交互。
    vim.fn.confirm = confirm
    if uri and message:match("^Connect to (ssh://[^\n]+)\n%- Installs Nvim ") == uri
      and (choices == "&Yes\n&No" or choices == "&Yes\n&Update Nvim\n&No")
    then
      return 1
    end
    return confirm(message, choices, ...)
  end
  local success, socket, teardown = pcall(connect, uri, chan)
  vim.fn.confirm = confirm
  if not success then
    error(socket, 0)
  end
  return socket, teardown
end
