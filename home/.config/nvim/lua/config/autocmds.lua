-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-------------------------------------------------------------------------------
-- 自动重载磁盘上被外部修改的文件
-------------------------------------------------------------------------------
-- LazyVim 默认只在 FocusGained / TermClose / TermLeave 时执行 checktime。
-- Neovide 一直保持焦点时（例如脚本或另一个编辑器改了同一个文件），
-- 这些事件不会触发，所以这里再加一个轻量的 1 秒轮询。
local uv = vim.uv or vim.loop
local reload_timer = uv.new_timer()
reload_timer:start(1000, 1000, vim.schedule_wrap(function()
  if vim.fn.getcmdwintype() == "" then
    vim.cmd("silent! checktime")
  end
end))
