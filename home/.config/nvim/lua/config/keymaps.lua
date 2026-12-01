-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-------------------------------------------------------------------------------
-- 终端 cwd：跟着当前文件走，不要落到 ~
-------------------------------------------------------------------------------
-- LazyVim 默认的 <leader>ft / <C-/> 用的是 LazyVim.root()，
-- 一旦 root 被解析成 $HOME（见 config/options.lua 里的 root_spec 说明），
-- 终端就会开在 ~。这里再兜一层：root 等于 $HOME 时改用文件所在目录。
local uv = vim.uv or vim.loop

local function term_cwd()
  local name = vim.api.nvim_buf_get_name(0)
  local home = uv.fs_realpath(vim.env.HOME) or vim.env.HOME
  local root = LazyVim.root()

  if root and root ~= "" and root ~= home then
    return root
  end
  if name ~= "" then
    local dir = vim.fs.dirname(name)
    if dir ~= "" and dir ~= "." then
      return dir
    end
  end
  return uv.cwd()
end

-- 终端里手动敲的 python / pytest 也要用项目 venv：
-- 从终端 cwd 往上找 .venv / venv / .env，找到就把 VIRTUAL_ENV + PATH 传进去。
-- 注意：nvim 本身不一定是从「已激活 venv 的 shell」里启动的，不能指望继承。
---@param dir string
---@return table<string, string>?
local function venv_env(dir)
  local d = dir
  for _ = 1, 8 do
    for _, name in ipairs({ ".venv", "venv", ".env" }) do
      local venv = d .. "/" .. name
      if uv.fs_stat(venv .. "/bin/python") then
        return {
          VIRTUAL_ENV = venv,
          PATH = venv .. "/bin:" .. (vim.env.PATH or ""),
        }
      end
    end
    local parent = vim.fs.dirname(d)
    if not parent or parent == d then
      break
    end
    d = parent
  end
end

---@return { cwd: string, env: table<string, string>? }
local function term_opts()
  local cwd = term_cwd()
  return { cwd = cwd, env = venv_env(cwd) }
end

--- 当前 tab 里已经显示出来的 snacks 终端（有就说明这次按键该「关」）
---@return snacks.win?
local function term_visible()
  local wins = vim.api.nvim_tabpage_list_wins(0)
  for _, t in ipairs(Snacks.terminal.list()) do
    for _, win in ipairs(wins) do
      if vim.api.nvim_win_get_buf(win) == t.buf then
        return t
      end
    end
  end
end

-- 上一次通过快捷键开出来的终端。关掉后 buffer 还活着，再按一次直接唤回同一个，
-- 而不是按当前 cwd 又新建一个（否则从别的项目里按一次会多出一个终端）。
---@type snacks.win?
local last_term

--- 一次开、再按一次关
local function term_toggle()
  local visible = term_visible()
  if visible then
    visible:hide()
    last_term = visible
    return
  end
  if last_term and last_term:buf_valid() then
    last_term:show():focus()
    return
  end
  last_term = Snacks.terminal.focus(nil, term_opts())
end

vim.keymap.set("n", "<leader>ft", function()
  Snacks.terminal(nil, term_opts())
end, { desc = "Terminal (Root Dir)" })

vim.keymap.set("n", "<leader>fT", function()
  Snacks.terminal()
end, { desc = "Terminal (cwd)" })

-- 终端开关：按一次开、再按一次关（关掉只是隐藏窗口，进程继续跑）
vim.keymap.set({ "n", "t" }, "<C-/>", term_toggle, { desc = "Toggle Terminal (Root Dir)" })
vim.keymap.set({ "n", "t" }, "<C-_>", term_toggle, { desc = "which_key_ignore" })
-- Ctrl+, 也指向同一个开关（终端模拟器/GUI 得能把这个键传给 Neovim）
vim.keymap.set({ "n", "t" }, "<C-,>", term_toggle, { desc = "Toggle Terminal (Root Dir)" })

-------------------------------------------------------------------------------
-- 插入模式：Ctrl+Shift+V 粘贴系统剪贴板
-------------------------------------------------------------------------------
-- Neovide 不会额外添加按键绑定，而且它把 Ctrl+Shift+V 也当作 Ctrl+V 发给
-- Neovim（见 neovide#1282），所以这里映射 <C-v>。
-- 原来的“原样插入下一个字符”仍然可以用 <C-q>（i_CTRL-Q 与 i_CTRL-V 等价）。
if vim.g.neovide then
  local function paste_clipboard()
    vim.api.nvim_paste(vim.fn.getreg("+"), true, -1)
  end

  -- Neovide 通常把 Ctrl+Shift+V 归一成 <C-v>；两个都映射以兼容不同版本。
  vim.keymap.set("i", "<C-v>", paste_clipboard, { desc = "Paste from system clipboard" })
  vim.keymap.set("i", "<C-S-v>", paste_clipboard, { desc = "Paste from system clipboard" })
end
