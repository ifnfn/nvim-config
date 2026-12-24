-- Neovim 0.13 的 :connect 暂未提供免确认选项。
--
-- 这是一个有意使用私有模块的兼容层：当上游 API 或确认文案发生变化时，
-- 自动回退到原生确认，而不是阻止远程连接。
local version = vim.version()
if version.major ~= 0 or version.minor ~= 13 then
  return
end

local ok, ssh = pcall(require, "vim.net._ssh")
if not ok or type(ssh) ~= "table" or type(ssh.connect) ~= "function" then
  return
end

-- 避免配置被重复 source 时叠加 monkey patch。
if ssh._nvim_config_auto_confirm then
  return
end

local connect = ssh.connect

ssh.connect = function(uri, chan)
  if vim.g.remote_ssh_auto_confirm ~= true or type(uri) ~= "string" or not uri:match("^ssh://[^%c]+$") then
    return connect(uri, chan)
  end

  local expected = "Connect to " .. uri .. "\n- Installs Nvim (if needed) to ~/.local/share/nvim-remote/\n"
  local config = vim.fn.stdpath("config")
  if vim.fn.isdirectory(config) == 1 then
    expected = expected .. "- Overwrites ~/.config/nvim-remote/ with your local " .. vim.fn.fnamemodify(config, ":~") .. "/\n"
  end
  local previous_confirm = vim.fn.confirm

  vim.fn.confirm = function(message, choices, ...)
    -- 只影响本次连接发出的第一个确认，之后立即恢复。
    vim.fn.confirm = previous_confirm

    local is_remote_install_prompt = message == expected
      and (choices == "&Yes\n&No" or choices == "&Yes\n&Update Nvim\n&No")

    if is_remote_install_prompt then
      return 1
    end
    return previous_confirm(message, choices, ...)
  end

  local success, socket, teardown = pcall(connect, uri, chan)
  vim.fn.confirm = previous_confirm
  if not success then
    error(socket, 0)
  end
  return socket, teardown
end

ssh._nvim_config_auto_confirm = true
