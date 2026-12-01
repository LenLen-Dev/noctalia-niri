# noctalia-niri

个人 **Arch Linux + niri + Noctalia** 桌面配置快照，保存于 2026-12-01。

- 桌面：niri 26.04 + Noctalia 5.6.0
- 终端：kitty 0.51.1；补全工具 eza / bat / fastfetch
- 编辑器：Neovim（LazyVim）+ Neovide 0.16.2；VS Code（插件清单见 [docs/VSCODE.md](docs/VSCODE.md)）
- 输入法：fcitx5 + Rime / 万象拼音（另有 WowType 配置）
- 截图：mark-shot 0.2.6（标注 + OCR，常驻托盘）
- 文件管理器：Dolphin（含“在此处打开”服务菜单）
- Shell：fish 4.9.3 + Starship + mise（zsh 配置已归档，见 `archive/`）
- 其他：`.jetbrains-helper` 压缩包（JetBrains 补丁，见下方警告）

> 这是一个**个人快照**，不是可移植的上游项目。配置中包含用户名路径、壁纸、
> 输入法词库和第三方二进制文件；上传前请先阅读 [安全与仓库可见性](#安全与仓库可见性)。
>
> 清单类信息：[字体](docs/FONTS.md) · [VS Code 插件](docs/VSCODE.md) ·
> [脚本与外部命令](docs/SCRIPTS.md)；文件数量、体积和版本见 [MANIFEST.md](MANIFEST.md)；
> 第三方许可见 [NOTICE.md](NOTICE.md)。

---

## 一键还原

```bash
git clone <你的仓库地址> noctalia-niri
cd noctalia-niri

# 先看会改哪些文件，不写入
./install.sh --dry-run

# 确认后安装；默认会把被覆盖的旧文件备份到
# ~/.config-backup-noctalia-niri/<时间戳>/
./install.sh
```

安装完成后：

1. 注销并重新登录 niri。
2. 重新部署 Rime：在 fcitx5 配置工具中点“重新部署”，或重启 fcitx5。
3. 打开 Noctalia 设置 → 主题，确认配色与模板已应用。
4. 首次启动 Neovim 会按 `lazy-lock.json` 下载插件。

如果只想恢复到临时目录做对比：

```bash
./install.sh --target /tmp/noctalia-niri-test
```

### 安装器做了什么

- 按 `home/` 下的相对路径复制到 `$HOME`。
- 把文本配置里的 `/home/leesyuu` 重写为 `--target` 指定的路径；
  用 `--no-rewrite` 可保留原路径。
- 覆盖前把旧文件复制到 `$HOME/.config-backup-noctalia-niri/<时间戳>/`；
  用 `--no-backup` 可关闭。
- 用 `--skip-jb` 可以跳过 `.jetbrains-helper` 压缩包（公开仓库或不需要补丁时）。
- 默认会把 `extras/jetbrains-helper.zip` 解压到 `~/.jetbrains-helper/`；
  解压前会备份旧的整个目录。
- 保留文件权限；安装后 `~/.local/bin/` 下所有脚本统一 `chmod 755`。
- 不会删除任何文件，也**不会**安装 `archive/`（旧 zsh 配置只是存档）。
- 安装后如果系统有 `niri`，会自动执行 `niri validate` 校验配置。

回滚示例：

```bash
cp -a ~/.config-backup-noctalia-niri/20261031-171500/. ~/
```

---

## 包含内容

| 类别 | 仓库内路径 | 说明 |
|---|---|---|
| niri | `home/.config/niri/config.kdl` | 主配置：输出、输入、布局、快捷键、窗口规则 |
| niri 主题 | `home/.config/niri/noctalia.kdl` | Noctalia 生成的颜色与焦点环 |
| Noctalia | `home/.config/noctalia/hooks.toml` | 登录/关机音效钩子 |
| Noctalia 状态 | `home/.local/state/noctalia/settings.toml` | 主题、壁纸、面板、锁屏等设置 |
| Noctalia 状态 | `home/.local/state/noctalia/state.toml` | 模板应用状态 |
| Noctalia 资源 | `home/.local/share/noctalia/custom-sounds/` | 登录、通知、关机音效 |
| Noctalia 色板 | `home/.local/state/noctalia/community-palettes/Oxocarbon.json` | 当前引用的社区色板 |
| 壁纸 | `home/Pictures/wallpapers/wallhaven-vp2w7m_2560x1440.png` | 当前壁纸，34 KB |
| 生成主题 | `home/.config/kitty/themes/`、`home/.config/btop/themes/` | Noctalia 生成的 kitty / btop 配色 |
| 生成主题 | `home/.config/gtk-3.0/`、`home/.config/gtk-4.0/` | GTK 配色与扩展 CSS |
| 生成主题 | `home/.config/qt5ct/colors/`、`home/.config/qt6ct/` | Qt 配色与字体 |
| 生成主题 | `home/.local/share/color-schemes/noctalia.colors` | KDE 配色方案 |
| 生成主题 | `home/.config/kdeglobals` | Dolphin 等 KDE 应用的字体/颜色 |
| kitty | `home/.config/kitty/kitty.conf`、`emoji.conf` | 字体、透明度、窗口行为、emoji 映射 |
| Neovide | `home/.config/neovide/config.toml` | 字体与字号 |
| Neovide 状态 | `home/.local/share/neovide/neovide-settings.json` | 上次窗口尺寸 |
| Neovim | `home/.config/nvim/` | LazyVim 配置、插件锁文件、Java/Python 说明 |
| 输入法 | `home/.config/fcitx5/` | fcitx5 主配置、profile、rime 插件配置 |
| Rime | `home/.local/share/fcitx5/rime/` | 万象方案、补丁、Lua、OpenCC、词库 |
| 环境变量 | `home/.config/environment.d/` | 光标、Qt、portal、输入法变量 |
| Shell | `home/.config/fish/`、`.bashrc`、`.bash_profile` | fish 入口与 `conf.d` PATH，bash 最小配置 |
| Shell（旧） | `archive/.zshenv`、`archive/.zshrc`、`archive/config-zsh/` | 2026-11 之前的 zsh 配置，仅存档，`install.sh` 不再安装 |
| 提示符 | `home/.config/starship.toml` | Starship 配置 |
| 工具版本 | `home/.config/mise/config.toml` | Java/Maven（Node 交给 dsh 自带运行时） |
| 字体策略 | `home/.config/fontconfig/fonts.conf` | JetBrainsMono Nerd Font + MiSans 全局重定向 |
| 终端美化 | `home/.config/bat/config`、`home/.config/fastfetch/` | bat 主题、fastfetch 主题与 ASCII logo |
| 截图 | `home/.config/mark-shot/config.json` | mark-shot 标注/OCR/选区参数 |
| VS Code | `home/.config/Code/User/settings.json` | 用户设置（插件清单见 docs） |
| 开机项 | `home/.config/autostart/Clash Verge.desktop` | Clash Verge 自启 |
| 文件管理器 | `home/.config/dolphinrc`、`kiorc`、`arkrc` | Dolphin / Ark 设置 |
| 文件管理器 | `home/.local/share/kio/servicemenus/open-here.desktop` | 右键“Kitty / VS Code / Neovide 打开” |
| 默认应用 | `home/.config/mimeapps.list` | 目录、浏览器、Alma/Clash Verge 链接关联 |
| 辅助脚本 | `home/.local/bin/` | `scratch-terminal`、`session-sound`、`dsh*`、`pnpm`、`convert`、`alma`（清单见 docs/SCRIPTS.md） |
| 字体清单 | `docs/FONTS.md` | 各应用引用的字体、来源、已弃用字体 |
| 插件清单 | `docs/VSCODE.md`、`docs/vscode-extensions.txt` | VS Code 45 个插件与版本 |
| 脚本章节 | `docs/SCRIPTS.md` | `.local/bin` 脚本、niri 调用的外部命令、会话启动项 |
| JetBrains 补丁 | `extras/jetbrains-helper.zip` | 压缩包，安装时解压到 `~/.jetbrains-helper/`（**私有仓库**，见警告） |
| 参考片段 | `extras/jetbrains-vmoptions/` | 当前 IDE 的 `-javaagent` 行，安装器不自动覆盖 |
| 依赖清单 | `packages-arch.txt` | 当前系统相关 Arch 包 |
| 排除说明 | `docs/EXCLUSIONS.md` | 哪些内容没打包、为什么 |

### 目录树（简）

```text
noctalia-niri/
├── README.md
├── MANIFEST.md / SHA256SUMS
├── install.sh
├── packages-arch.txt
├── docs/
│   ├── EXCLUSIONS.md
│   ├── FONTS.md
│   ├── SCRIPTS.md
│   ├── VSCODE.md
│   └── vscode-extensions.txt
├── extras/
│   ├── jetbrains-helper.zip
│   └── jetbrains-vmoptions/
│       ├── idea64.vmoptions
│       └── pycharm64.vmoptions
├── archive/                     # 2026-11 之前的 zsh 配置，仅存档
│   ├── .zshenv
│   ├── .zshrc
│   └── config-zsh/
└── home/
    ├── .bashrc / .bash_profile
    ├── .config/
    │   ├── niri/                # config.kdl + noctalia.kdl
    │   ├── noctalia/            # hooks.toml
    │   ├── kitty/               # kitty.conf + emoji.conf + current-theme.conf
    │   ├── neovide/ nvim/
    │   ├── fish/                # config.fish + conf.d/
    │   ├── fcitx5/              # config, profile, conf/*
    │   ├── environment.d/
    │   ├── fontconfig/          # fonts.conf（全局字体栈）
    │   ├── fastfetch/ bat/      # 终端美化
    │   ├── mark-shot/           # 截图工具配置
    │   ├── Code/User/           # VS Code 用户设置
    │   ├── autostart/           # Clash Verge 自启
    │   ├── gtk-3.0/ gtk-4.0/ qt5ct/ qt6ct/ kdeglobals
    │   ├── btop/ mise/ starship.toml
    │   └── xdg-desktop-portal/
    ├── .local/
    │   ├── bin/                 # 8 个脚本，见 docs/SCRIPTS.md
    │   ├── state/noctalia/
    │   └── share/
    │       ├── fcitx5/rime/
    │       ├── noctalia/
    │       ├── color-schemes/
    │       ├── kio/
    │       └── neovide/
    └── Pictures/wallpapers/
```

---

## niri

主配置是完整快照，不是最小示例，包含：

- `eDP-2` 2560x1440@165.003、scale 1.5（不再固定 `position`，由 niri 自动排列）；
- 触控板自然滚动、鼠标 flat 加速；
- macOS 光标、32px；
- 方角窗口 + Chromium/VS Code 12px 圆角例外；
- Dolphin 浮动 1080x730、Neovide/Firefox/PokeMMO/btop/missioncenter 最大化；
- JetBrains 全家桶（IDEA/PyCharm/GoLand/WebStorm/RustRover）打开即最大化；
- Noctalia arch-updater 插件弹出的终端浮动，不挤占平铺布局；
- 启动项：`noctalia`、`mark-shot --tray`；
- Noctalia 启动、锁屏、剪贴板、启动器、亮度/音量/媒体键；
- `Mod+Shift+S` 调 mark-shot 区域截图（`Print` 系列仍是 niri 原生截图）；
- `debug` 中 `honor-xdg-activation-with-invalid-serial` 与
  `wait-for-frame-completion-before-queueing`（NVIDIA/Chromium 缓解项）。

修改后可用以下命令校验：

```bash
niri validate -c ~/.config/niri/config.kdl
```

重新加载：

```bash
niri msg action load-config-file
```

> `config.kdl` 里的 `/home/leesyuu` 是备份时的真实路径；`install.sh` 会按目标
> 路径重写。直接手动复制到新机器时，请同时修改 `XCURSOR_PATH` 和
> `scratch-terminal` 的路径。

---

## Noctalia 主题

Noctalia 的主题由 `settings.toml` 驱动，并把颜色模板写到多个应用：

- `~/.config/niri/noctalia.kdl`
- `~/.config/kitty/themes/noctalia.conf`
- `~/.config/btop/themes/noctalia.theme`
- `~/.config/gtk-3.0/noctalia.css`、`~/.config/gtk-4.0/noctalia.css`
- `~/.config/qt5ct/colors/noctalia.conf`、`~/.config/qt6ct/colors/noctalia.conf`
- `~/.local/share/color-schemes/noctalia.colors`

这些生成文件已一并保存，方便对比或直接使用；正常还原时 Noctalia 也会重新生成。
如果 Noctalia 正在运行，它可能在退出时写回 `settings.toml`，所以**最好先退出
Noctalia 再执行安装**，或安装后到设置里重新确认主题。

当前关键设置（节选）：

```toml
[theme]
builtin = "Gruvbox"
community_palette = "Oxocarbon"
mode = "dark"
source = "builtin"
wallpaper_scheme = "m3-content"

[bar.default]
font_family = "JetBrainsMono Nerd Font Propo"
start = [ "launcher", "wallpaper", "workspaces", "active_window", "taskbar", "bongocat" ]
end = [ "media", "tray", "notifications", "clipboard", "screenshot", "caffeine",
        "network", "bluetooth", "volume", "brightness", "battery",
        "yuuto/arch-updater:widget", "control-center", "clock", "session" ]

[plugins]
enabled = [ "yuuto/arch-updater" ]      # plugin_settings 里 auto_check_hours = 6

[wallpaper.default]
path = "/home/leesyuu/Pictures/wallpapers/wallhaven-vp2w7m_2560x1440.png"

[wallpaper.monitors.eDP-2]
```

- 面板新增 `bongocat`（`audio_spectrum = true`）与 arch-updater 小组件；
  旧版本的 `audio_visualizer` 已移除；
- 输出改名后，锁屏组件 id 也从 `lockscreen-login-box@eDP-1` 变成 `@eDP-2`；
- `state.toml` 里的 `plugin_store.recommendation_secret` 属于账号侧凭据字段，
  提交前已剥离；
- 壁纸已包含在仓库中，安装后路径会重写为新的 `$HOME`。

---

## 输入法：fcitx5 + Rime / 万象

已保存：

- `~/.config/fcitx5/config`、`profile`（只保留 rime 一个输入法，触发键 `Control+space`）
- `~/.config/fcitx5/conf/{rime,clipboard,notifications}.conf`
- `~/.config/fcitx5/conf/classicui.conf`（候选窗主题 `spring`、竖排关闭、PerScreenDPI）
- `~/.config/fcitx5/conf/wowtype.conf`（WowType 布局：横向、9 候选、模糊音、语音/翻译开关）
- `~/.local/share/fcitx5/rime/` 下的：
  - 万象方案与补丁（`*.schema.yaml`、`custom/*.custom.yaml`）
  - 其他输入方案的 `*.custom.yaml`（bopomofo / cangjie5 / luna_pinyin / stroke / terra_pinyin 等，默认未启用）
  - 词库（`dicts/*.dict.yaml`、`wanxiang_reverse.dict.yaml`、`user.dict.yaml`）
  - Lua 扩展（`lua/`）
  - OpenCC 数据（`opencc/`）
  - `default.yaml`、`user.yaml`、`custom_phrase.dict.yaml`

**未包含**（见 [docs/EXCLUSIONS.md](docs/EXCLUSIONS.md)）：

- `build/`：Rime 编译缓存，部署时会重建；
- `*.userdb/`：个人学习记录（含输入统计）；
- `sync/`：同步快照；
- `wanxiang-lts-zh-hans.gram`：399 MB 语法模型，超过 GitHub 单文件限制；
- `installation.yaml`：机器安装 ID。

还原步骤：

```bash
# 1. 安装 fcitx5 与 Rime
sudo pacman -S fcitx5 fcitx5-gtk fcitx5-qt fcitx5-rime fcitx5-configtool

# 2. 如使用万象，先安装万象本体（AUR 包名以实际为准），
#    再把本仓库的 rime/ 覆盖到 ~/.local/share/fcitx5/rime/
# 3. 清掉旧编译缓存，强制重建
rm -rf ~/.local/share/fcitx5/rime/build/*
# 4. 重启 fcitx5，或在配置工具里“重新部署”
fcitx5-remote -e
fcitx5 -r -d
```

如果没有安装万象本体，本仓库已带主要词库，但仍建议从
[amzxyz/rime-wanxiang](https://github.com/amzxyz/rime-wanxiang) 安装同版本，
以获得语法模型和完整脚本。

环境变量（`~/.config/environment.d/im.conf`）：

```ini
GTK_IM_MODULE=fcitx
QT_IM_MODULE=fcitx
XMODIFIERS=@im=fcitx
SDL_IM_MODULE=fcitx
GLFW_IM_MODULE=ibus
```

`GLFW_IM_MODULE=ibus` 是当前配置的一部分（部分 GLFW 程序走 ibus 协议），
如果 Neovide/游戏输入异常，可以尝试改成 `fcitx` 或删除。

---

## 环境变量与 Shell

`~/.config/environment.d/` 通过 systemd 用户环境生效，niri 的 `environment {}`
块也设置了同样的关键变量。两者都保留，避免图形会话与 systemd 服务行为不一致。

```ini
# 50-cursor.conf
XCURSOR_THEME=macOS
XCURSOR_SIZE=32
XCURSOR_PATH=/home/leesyuu/.icons:/usr/share/icons:/usr/share/pixmaps

# 50-qt.conf
QT_QPA_PLATFORMTHEME=kde

# 60-portal.conf
GTK_USE_PORTAL=1
```

fish 结构（`$SHELL=/usr/bin/fish`）：

- `~/.config/fish/config.fish`：交互式时 `eza` 代替 `ls`、`bat` 代替 `cat`，
  并 `mise activate fish | source`；
- `~/.config/fish/conf.d/00-local-bin.fish`：把 `~/.local/bin`、
  `~/.local/share/npm-global/bin` 提到 `PATH` 前面；
- `~/.bashrc`：同样的 eza/bat 别名 + `grep` 颜色，供 `bash -lc` 使用；
- `~/.config/mise/config.toml`：只保留 `java = temurin-27`、`maven`——
  Node 不再走 mise，统一由 dsh 自带运行时（`~/.local/share/dsh/runtime/node`）提供。

> zsh 时代的 `~/.zshenv`、`~/.zshrc`、`~/.config/zsh/*` 已移到 `archive/`，
> `install.sh` 不会安装它们；原文件仍可在 git 历史里查到。

---

## kitty / Neovide / Neovim

- kitty 使用 `JetBrainsMono Nerd Font Mono` 13pt，无标题栏，关闭确认弹窗，
  `shell /usr/bin/fish`；配色先 include `themes/noctalia.conf`，再由
  `BEGIN_KITTY_THEME` 块里的 `current-theme.conf`（Gruvbox Material Dark Hard）覆盖。
- Neovide 使用 `JetBrainsMono Nerd Font Mono` + `MiSans` 回退，14.0；
  `options.lua` 里把 `neovide_refresh_rate` 设成 165（仅 `--no-vsync` 时生效）。
- Neovim 额外启用了 LazyVim 的 `lang.rust` extra，treesitter 预装
  `latex/css/scss/svelte/typst/vue`（norg 需手工编译，配置里有命令）。
- Neovim 是 LazyVim 配置，`lazy-lock.json` 锁定插件版本；首次启动需要网络。

---

## 字体策略（新增）

`~/.config/fontconfig/fonts.conf` 是 2026-11 新增的全局字体映射：

- UI / `sans-serif` / `system-ui` / `serif` → `JetBrainsMono Nerd Font Propo`，
  CJK 回退 `MiSans`，emoji 回退 `Noto Color Emoji`；
- `monospace` / 终端 / 编辑器 → `JetBrainsMono Nerd Font Mono`，同样 CJK/emoji 回退；
- `lang` 含 `zh` 的请求一律 prepend `MiSans`；
- `Noto Sans (SC/CJK SC)`、`PingFang SC`、`Microsoft YaHei`、`Source Han *`、
  `Ubuntu`、`Cantarell`、`DejaVu Sans`、`Arial`、`Helvetica` 等网页常点名的家族
  全部 `binding="same"` 指向同一套栈，避免掉进 `Noto Sans CJK JP` 的日文字形。

细节与各应用实际引用见 [docs/FONTS.md](docs/FONTS.md)。

---

## 终端美化：eza / bat / fastfetch

- `~/.config/bat/config`：`--theme=gruvbox-dark --italic-text=always`；
- `~/.config/fastfetch/`：自定义 `config.jsonc` + `ascii.txt` 与说明，带 Nerd Font 图标；
- `~/.bashrc` / `~/.config/fish/config.fish`：`ls`→`eza --icons=always`、
  `cat`→`bat --style=plain`，另有 `ll/la/lt` 别名。

---

## 截图：mark-shot

- `mark-shot --tray` 随 niri 启动常驻托盘；
- `Mod+Shift+S` → `mark-shot`（区域截图，可直接标注 / 贴图 / OCR）；
- OCR 后端 `rapidocr`，`resultPanel = true`，超时 30s；
- 配置文件里的 `globalHotkeys.capture = "Ctrl+Alt+S"` 目前 `enabled = false`，
  真正生效的是上面的 niri 绑定；
- 配置已入库（`home/.config/mark-shot/config.json`，API key 全空），
  选区历史与锁文件不入库。

---

## VS Code

只保存用户设置与插件清单：

- `home/.config/Code/User/settings.json`：`Shades of Purple (Super Dark)` 主题、
  `material-icon-theme` 图标、`CommitMono Nerd Font Propo` 18pt、关闭 Workspace Trust、Copilot 全关；
- `docs/vscode-extensions.txt`：45 个插件（`code --list-extensions --show-versions` 导出）；
- 恢复：`cut -d@ -f1 docs/vscode-extensions.txt | xargs -n1 code --install-extension`。

分组说明见 [docs/VSCODE.md](docs/VSCODE.md)。

---

## 脚本清单

`~/.local/bin/` 现共 8 个脚本入库：`scratch-terminal`、`session-sound`、
`dsh`、`dsh-update`、`dsh-update-node`、`pnpm`、`convert`、`alma`。
每个脚本的作用、依赖，以及 niri 快捷键调用的所有外部命令（`noctalia msg`、
`wpctl`、`playerctl`、`missioncenter`、`mark-shot`…）整理在
[docs/SCRIPTS.md](docs/SCRIPTS.md)。

---

## 文件管理器（Dolphin）

- `dolphinrc`：关闭菜单栏、32px 预览、BreezeDark；
- `kiorc`：删除/清空回收站二次确认；
- `arkrc`：侧边栏、状态栏；
- `open-here.desktop`：目录右键“在此处打开 Kitty / VS Code / Neovide”；
- `mimeapps.list`：目录默认 Dolphin，HTTP/HTTPS 默认 Firefox；
- `kdeglobals`：字体 JetBrainsMono Nerd Font Propo（fixed 用 Mono），图标 Papirus-Dark。

`~/.config/session/dolphin_*`（上次打开的标签页）**未包含**，因为其中含有
个人文件路径。

---

## `.jetbrains-helper`（重要警告）

`extras/jetbrains-helper.zip` 是当前机器上的 **ja-netfilter** 补丁及插件，
已压缩成一个约 408 KB 的 zip 包（不再以散开目录提交）：

```text
.jetbrains-helper/core/
├── ja-netfilter.jar
├── version                 # 2025.3.0_1
├── config/{dns,power,url}.conf
└── plugins/*.jar
```

`install.sh` 会把它解压到 `~/.jetbrains-helper/`，但**不会**自动修改 IDE 的
VM options。当前 IDE 的 javaagent 行保存在 `extras/jetbrains-vmoptions/`：

```text
-javaagent:/home/leesyuu/.jetbrains-helper/core/ja-netfilter.jar
```

在新机器上，打开 IDE 的 **Help → Edit Custom VM Options**，把路径改成
`-javaagent:$HOME/.jetbrains-helper/core/ja-netfilter.jar`，不要直接覆盖已有的
`*.vmoptions`（其中可能还有堆大小、编码等设置）。

> ⚠️ **强烈建议把仓库设为 Private。**
> 该压缩包是第三方破解/绕过授权工具，公开分发可能违反 JetBrains 许可协议和
> GitHub 的可接受使用政策。仓库中的 `idea.key` / `pycharm.key` / 插件
> license 文件**没有**被包含。
>
> 如果一定要公开仓库，请在**第一次 push 前**删除该压缩包并清理历史：
>
> ```bash
> rm -f extras/jetbrains-helper.zip
> # 或者保留本地文件但从 git 中移除：
> # git rm --cached extras/jetbrains-helper.zip
> # printf 'extras/jetbrains-helper.zip\n' >> .gitignore
> ```
>
> 一旦已经 push 到公开仓库，仅删除文件不够，历史里仍然可见；需要重写历史
> 或删除仓库重建。

---

## 依赖与未包含内容

### 运行环境

- Arch Linux（当前快照，2026-12-01）
- niri 26.04、Noctalia 5.6.0
- kitty 0.51.1、Neovide 0.16.2、Neovim 0.12.6
- fcitx5 5.1.24、fcitx5-rime、万象拼音、WowType 配置
- Dolphin / Ark / KDE 平台主题
- fish、Starship、mise（Node 由 dsh 自带运行时提供）
- eza、bat、fastfetch、mark-shot

完整包名见 [packages-arch.txt](packages-arch.txt)。AUR 包（`niri-git`、
`noctalia` 等）请按本机仓库实际名称安装。

### 字体

配置引用了以下字体，仓库不包含字体文件（字体文件本身约 8.6 GB）：

- `JetBrainsMono Nerd Font Mono` / `JetBrainsMono Nerd Font Propo`
  （`ttf-jetbrains-mono-nerd`，等宽与比例两种用途）
- `CommitMono Nerd Font Propo`（VS Code 编辑器字体，来自 Nerd Fonts v3.5.1 包）
- `MiSans`（CJK 回退，10 个字重）
- `Noto Sans CJK` / `Noto Color Emoji`

`LXGW WenKai Screen`（霞鹜文楷）已不再被任何配置引用，系统里也已卸载。
各应用具体引用了哪一款、字号多少、`fontconfig` 如何重定向，见
[docs/FONTS.md](docs/FONTS.md)。

安装后运行 `fc-cache -fv`，再用 `fc-list | grep -i ...` 确认。

### 光标与图标

- 光标：`macOS`（v2.0.1 XCursors，约 21 MB），位于 `~/.icons/macOS`；
- 图标：Papirus-Dark；
- 这两项没有打包，避免仓库体积和第三方素材授权问题。若新机器没有，
  niri 会回退到系统默认光标。

### 其他未包含

- `~/.config/session/dolphin_*`（个人标签页路径）
- `~/.config/JetBrains/*/*.key`、插件 license（授权文件）
- shell history、日志、缓存、Rime `build/` / `userdb` / `sync`
- 壁纸以外的图片、下载文件、项目代码

详见 [docs/EXCLUSIONS.md](docs/EXCLUSIONS.md)。

---

## 安全与仓库可见性

已检查仓库内容，没有发现 API token、SSH 私钥、密码或浏览器 cookie。
但仍包含：

- 用户名 `leesyuu` 和邮箱（仅出现在 git 提交信息，可自行修改）；
- 个人壁纸、输入法词库、软件配置；
- `.jetbrains-helper.zip` 第三方二进制压缩包。

**推荐：Private 仓库。** 如果只想公开“桌面配置”部分，可以：

```bash
# 删除补丁压缩包后再初始化/提交
rm -f extras/jetbrains-helper.zip
# 同时删除 extras/jetbrains-vmoptions（可选）
```

这样公开仓库只包含 niri / Noctalia / kitty / Neovim / 输入法等配置。

---

## 上传到 GitHub

仓库已经是一个本地 git 仓库（如果没有，执行 `git init`）。推荐用 SSH：

```bash
# 1. 在 GitHub 网页新建仓库（建议 Private），不要勾选 README/.gitignore
# 2. 关联并推送
git remote add origin git@github.com:<你的用户名>/noctalia-niri.git
git branch -M main
git push -u origin main
```

如果使用 HTTPS：

```bash
git remote add origin https://github.com/<你的用户名>/noctalia-niri.git
git push -u origin main
```

以后在新机器上：

```bash
git clone git@github.com:<你的用户名>/noctalia-niri.git
cd noctalia-niri
./install.sh --dry-run
./install.sh
```

### 仓库体积

Rime 词库使仓库约 **68 MB**，最大单文件约 **49.5 MB**（`jichu.dict.yaml`），
低于 GitHub 100 MB 单文件限制。首次 push/clone 会稍慢；如果以后加入
`wanxiang-lts-zh-hans.gram`（399 MB），需要 Git LFS 或单独的 Release 附件。

---

## 第三方内容与许可

- Rime / 万象拼音词库与方案：来自
  [amzxyz/rime-wanxiang](https://github.com/amzxyz/rime-wanxiang)，
  其 README 标注为 **CC BY 4.0**；本仓库仅作个人备份，转载请注明来源。
- `.jetbrains-helper.zip` / ja-netfilter：第三方工具，许可与合规性由使用者自行负责。
- Noctalia 生成的配色文件：由本机 Noctalia 生成，随配置一并备份。
- 壁纸：来自 Wallhaven（`wallhaven-vp2w7m`），仅个人使用。

如果公开仓库，请保留以上 attribution，并自行确认第三方素材的再分发许可。
完整说明见 [NOTICE.md](NOTICE.md)。
