-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- 状态栏贴到窗口最后一行：默认 cmdheight=1 会在底部给命令行留一行空白
vim.opt.cmdheight = 0

-- 文件在磁盘上被外部修改时自动重载（配合 autocmds.lua 里的定时 checktime）
vim.opt.autoread = true

-------------------------------------------------------------------------------
-- 把 mason 的 bin 提前放进 PATH
-------------------------------------------------------------------------------
-- mason 自己 setup 时也会 prepend，但它是懒加载的（打开文件才加载）。
-- 在那之前如果跑 :TSInstall / :checkhealth，会找不到 mason 装的 tree-sitter CLI，
-- 报 "tree-sitter-cli not found"。这里提前加一次，重复 prepend 无副作用。
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
if vim.uv.fs_stat(mason_bin) then
  vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
end

-------------------------------------------------------------------------------
-- 光标：显式绑定高亮组
-------------------------------------------------------------------------------
-- Neovim 默认的 guicursor 不带高亮组名（如 n-v-c-sm:block），此时 UI 收到的
-- mode_info_set 里 attr_id 为 0，Neovide 会按文档「attr_id 为 0 时交换默认
-- 颜色」处理，也就是用 Normal 的 fg/bg 反色，Cursor 组的设置完全被忽略。
-- 所以在每一项后面显式写上 -Cursor / -TermCursor，光标颜色才会取自这些组。
vim.opt.guicursor =
  "n-v-c-sm:block-Cursor,i-ci-ve:ver25-Cursor,r-cr-o:hor20-Cursor,t:block-blinkon500-blinkoff500-TermCursor"

-------------------------------------------------------------------------------
-- root 解析：不要让 root 退化成 $HOME
-------------------------------------------------------------------------------
-- 背景：~/.git 存在（家目录本身是个 git 仓库），而 LazyVim 默认
--   root_spec = { "lsp", { ".git", "lua" }, "cwd" }
-- 对「在 ~ 下、又不在任何项目里」的文件会一路向上命中 ~/.git，
-- 于是 LazyVim.root() = ~，<leader>ft / <C-/> 打开的终端就落在 ~。
-- 这里在 lsp / git 两层把 $HOME 过滤掉，再用「文件所在目录」兜底，最后才退到 cwd。
local Root = require("lazyvim.util.root")
local home = Root.realpath(vim.env.HOME)

local function no_home(paths)
  local ret = {}
  for _, p in ipairs(paths or {}) do
    local rp = Root.realpath(p)
    if rp and rp ~= home and not vim.tbl_contains(ret, rp) then
      ret[#ret + 1] = rp
    end
  end
  return ret
end

local function root_lsp(buf)
  return no_home(Root.detectors.lsp(buf))
end

local function root_project(buf)
  return no_home(Root.detectors.pattern(buf, { ".git", "lua" }))
end

-- 文件自己所在的目录永远可信（比如 ~/x.md 的 root 就应该是 ~）
local function root_file(buf)
  local path = Root.bufpath(buf)
  return path and { vim.fs.dirname(path) } or {}
end

vim.g.root_spec = { root_lsp, root_project, root_file, "cwd" }

-------------------------------------------------------------------------------
-- 关掉用不到的 remote provider
-------------------------------------------------------------------------------
-- :checkhealth vim.provider 会报 node / python3 / perl / ruby 缺少宿主包。
-- 这些 provider 只服务于「用 node/python/ruby/perl 写的 remote plugin」，
-- 当前配置（LazyVim + snacks + blink + dap）一个都不用，属于纯噪声。
-- 真要用某个 provider 时，把对应一行注释掉，再按 :help provider 装宿主包。
vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

-------------------------------------------------------------------------------
-- Neovide：帧率
-------------------------------------------------------------------------------
-- 显示器是 2560x1440 @165Hz（niri: eDP-2 当前 165.003Hz），所以把 Neovide 的
-- 渲染目标也设成 165。
--
-- 注意这个值**只在关闭 vsync 时才生效**（官方文档原话："This setting is only
-- effective when not using vsync, for example by passing --no-vsync"）。vsync
-- 开着（默认）时渲染节拍由合成器/显示器决定，也就是已经是 165Hz 了；
-- 设 g:neovide_refresh_rate 只是为了在你想用 --no-vsync 换取更低延迟时有正确的上限。
--
-- 失焦时降帧省电（默认值就是 5；Wayland 下不一定生效）。
if vim.g.neovide then
  vim.g.neovide_refresh_rate = 165
  vim.g.neovide_refresh_rate_idle = 5
end
