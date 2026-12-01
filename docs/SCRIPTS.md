# 脚本与外部命令清单（当前机器，2026-12-01）

分三类：**仓库内的脚本**（可还原）、**未入库的工具二进制**（体积原因）、
**由 niri / Noctalia 调用的外部命令**（只记录，不需入库）。

## 1. 仓库内脚本：`~/.local/bin/`

| 文件 | 行数 | 作用 | 依赖 |
|---|---:|---|---|
| `scratch-terminal` | 40 | niri 下的“临时终端”：用 `niri msg --json windows` 找 `app_id=kitty-scratch`，已存在就聚焦，否则 `nohup setsid kitty --class kitty-scratch` 起一个 800×460 浮动窗口 | `niri`、`kitty`、`python3` |
| `session-sound` | 35 | 登录/关机音效，`login` 延迟 1s、`shutdown` 立即；先轮询 `pactl info` 等 PipeWire 就绪，再 `paplay` 播放 `~/.local/share/noctalia/custom-sounds/*.oga` | `pactl`、`paplay` |
| `dsh` | 30 | DeepSeek Harness 启动器：把 `~/.local/share/dsh/runtime/node/bin` 放进 `PATH`，用自带 node 执行 `dsh/lib/bin.js`；开头是一段 `dsh-purge` shim（用于定位 `DSH_HOME`） | 自带 node |
| `dsh-update` | 18 | 用自带 node/npm 升级 `@deepseek-ai/dsh@latest`，带 `--allow-scripts` 白名单 | 网络 |
| `dsh-update-node` | 30 | 原子替换 dsh 自带 node：下载官方 tar.xz + `SHASUMS256.txt` 校验，旧版本留 `runtime/node.prev` | `curl`、`sha256sum` |
| `pnpm` | 8 | 用 dsh 自带 node 跑 `pnpm.mjs`，避免和系统/mise 的 node 打架 | 自带 node |
| `convert` | 3 | ImageMagick 7 包装（`~/.local/opt/imagemagick/bin/magick`） | 本地 opt 安装 |
| `alma` | 3 | Alma（AI 客户端）CLI 包装，调用 `~/.local/opt/alma/alma-server/resources/bun/bun` + `resources/cli/alma` | 本地 opt 安装 |

> `install.sh` 会把 `.local/bin` 下所有文件恢复为 `755`，并把文本里写死的
> `/home/leesyuu` 重写为目标 `$HOME`（`alma`、`convert`、`dsh*`、`pnpm` 都在
> `needs_rewrite` 白名单里）。

## 2. 未入库的二进制（`~/.local/bin` 其余内容）

| 文件 | 大小 | 说明 |
|---|---:|---|
| `lazygit` | 20 MB | TUI git 客户端 |
| `uv` / `uvx` | 38 / 0.3 MB | Python 包与工具运行器（`~/.local/share/uv` 存版本） |
| `tectonic` | 26 MB | LaTeX 引擎（Neovim `snacks.image` 渲染公式用） |
| `herdr-core`（`hc` 软链） | 8 MB | 本地自编译工具 |
| `magick` → `~/.local/opt/imagemagick/bin/magick` | 软链 | ImageMagick 7 |
| `~/.local/opt/alma/` | — | Alma 的 bun 运行时 |

这些都不进仓库；重装时重新下载/编译，或只保留包装脚本（已入库）。

## 3. niri 快捷键调用的外部命令

| 快捷键 | 命令 | 依赖包 |
|---|---|---|
| `Mod+Return` | `kitty` | kitty |
| `Mod+Slash` | `~/.local/bin/scratch-terminal` | 本仓库脚本 |
| `Mod+E` | `dolphin` | dolphin |
| `Mod+B` | `firefox` | firefox |
| `Mod+Space` / `Mod+V` | `noctalia msg panel-toggle launcher \| clipboard` | noctalia |
| `Super+Alt+L` | `noctalia msg session lock` | noctalia |
| `Alt+grave` | `noctalia msg window-switcher hold` | noctalia |
| `Ctrl+Shift+escape` | `missioncenter` | mission-center |
| `Mod+Shift+S` | `mark-shot`（区域截图 + 标注 + OCR） | mark-shot |
| `Print` / `Ctrl+Print` / `Alt+Print` | niri 原生 `screenshot` / `screenshot-screen` / `screenshot-window` | niri |
| `XF86Audio{Raise,Lower,Mute,MicMute}` | `wpctl set-volume \| set-mute ...` | wireplumber |
| `XF86Audio{Play,Stop,Prev,Next}` | `playerctl play-pause \| stop \| previous \| next` | playerctl |
| `XF86MonBrightness{Up,Down}` | `noctalia msg brightness-up \| brightness-down` | noctalia（不用 brightnessctl） |

## 4. 会话启动项

| 位置 | 内容 |
|---|---|
| `niri config.kdl` → `spawn-at-startup "noctalia"` | 状态栏/面板/锁屏 |
| `niri config.kdl` → `spawn-at-startup "mark-shot" "--tray"` | 截图工具常驻托盘 |
| `~/.config/autostart/Clash Verge.desktop` | `clash-verge` 开机代理 |
| `~/.config/noctalia/hooks.toml` | `started` → `session-sound login`，`shutting_down` → `session-sound shutdown` |
| `~/.config/systemd/user/` | 只有 pipewire / wireplumber / pipewire-pulse 的 enable 软链 |

## 5. Noctalia 侧

- 启用插件：`yuuto/arch-updater`（`auto_check_hours = 6`，弹出的终端在 niri 里
  被 `app-id` 规则设为浮动）；
- 面板组件：`launcher`、`wallpaper`、`workspaces`、`active_window`、`taskbar`、
  `bongocat`（`audio_spectrum = true`，读取 3 个 `/dev/input/by-*` 键盘设备）、
  `media`、`tray`、`notifications`、`clipboard`、`sysmon`、`volume`、`brightness`、
  `battery`、`clock`、`session`、`control-center`（已关闭）；
- 社区色板 `Oxocarbon`，内置主题 `Gruvbox`；
- 语言 `zh-Hans`，剪贴板自动粘贴键 `ctrl_shift_v`，应用以 systemd 服务方式启动。

## 6. mark-shot（截图/标注/OCR）

- 配置：`~/.config/mark-shot/config.json`（已入库，API key 全为空）；
- OCR 后端 `rapidocr`，`resultPanel = true`，超时 30s；
- 内置全局热键字段是 `Ctrl+Alt+S`，但 `globalHotkeys.enabled = false`——
  **实际生效的是 niri 的 `Mod+Shift+S`**（`spawn "mark-shot"`）；
- 选区历史、贴图状态、锁文件不入库。

## 7. Shell 侧

```fish
# ~/.config/fish/config.fish（交互式）
alias ls='eza --icons=always --group-directories-first'   # eza
alias cat='bat --style=plain --paging=never'             # bat
mise activate fish | source                               # mise
```

```fish
# ~/.config/fish/conf.d/00-local-bin.fish
# 把 ~/.local/bin、~/.local/share/npm-global/bin 提前到 PATH
```

`~/.bashrc` 保留同样的 eza/bat 别名（非交互式直接 return），供脚本里的
`bash -lc` 使用。

## 8. 常用校验

```bash
# 脚本语法
bash -n ~/.local/bin/scratch-terminal ~/.local/bin/session-sound
sh -n ~/.local/bin/dsh ~/.local/bin/dsh-update ~/.local/bin/dsh-update-node \
      ~/.local/bin/pnpm ~/.local/bin/alma ~/.local/bin/convert

# niri 配置
niri validate -c ~/.config/niri/config.kdl
```
