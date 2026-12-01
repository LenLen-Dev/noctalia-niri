# 字体清单（当前机器，2026-12-01）

字体文件不进仓库（约 8.6 GB），这里记录**用了什么、装在哪、怎么装回来**。

## 1. 字体栈（全局策略）

`~/.config/fontconfig/fonts.conf` 把几乎所有常见家族都重定向到同一套字体栈：

| 用途 | 首选 | CJK 回退 | emoji |
|---|---|---|---|
| UI / `sans-serif` / `system-ui` / `serif` | `JetBrainsMono Nerd Font Propo` | `MiSans` | `Noto Color Emoji` |
| 等宽 / `monospace` / 终端 / 编辑器 | `JetBrainsMono Nerd Font Mono` | `MiSans` | `Noto Color Emoji` |
| `lang` 含 `zh` 的任意请求 | `MiSans`（prepend, binding strong） | — | — |

另外把 `Ubuntu`、`Cantarell`、`DejaVu Sans`、`Noto Sans`、`Segoe UI`、`Helvetica`、
`Arial`、`Liberation Sans`、`Noto Sans SC/CJK SC`、`Source Han Sans SC`、
`Microsoft YaHei (UI)`、`PingFang SC`、`Hiragino Sans GB`、`Noto Serif SC/CJK SC`、
`Source Han Serif SC` 全部 `binding="same"` 指向上面那套栈。

> 目的：网页常直接点名 `Noto Sans` / `PingFang SC`，不重定向就会掉进
> `Noto Sans CJK JP`（日文字形），中文字形会不对。

## 2. 各应用实际引用的字体

| 应用 | 配置 | 字体 / 字号 |
|---|---|---|
| kitty | `.config/kitty/kitty.conf` | `JetBrainsMono Nerd Font Mono` 13 |
| Neovide | `.config/neovide/config.toml` | `JetBrainsMono Nerd Font Mono`（Regular/Bold/Italic/BoldItalic）+ `MiSans` 回退，14.0 |
| Neovim（终端内） | 跟随 kitty | `JetBrainsMono Nerd Font Mono` |
| GTK 3 / GTK 4 | `.config/gtk-3.0/settings.ini`、`.config/gtk-4.0/settings.ini` | `JetBrainsMono Nerd Font Propo` 11 |
| KDE / Dolphin | `.config/kdeglobals` | `font/menuFont/toolBarFont` = Propo 11，`fixed` = Mono 11 |
| Qt 6 | `.config/qt6ct/qt6ct.conf` | `general` = Propo 11，`fixed` = Mono 11 |
| Noctalia 面板 | `.local/state/noctalia/settings.toml` | `font_family = "JetBrainsMono Nerd Font Propo"` |
| VS Code | `.config/Code/User/settings.json` | `CommitMono Nerd Font Propo` 18（**独立于上面的字体栈**） |
| fcitx5 候选窗 | `.config/fcitx5/conf/classicui.conf` | 主题 `spring`，字体继承 fontconfig |

`Propo` = Nerd Fonts 的比例宽度版（图标按比例排版），`Mono` = 强制等宽版。
同一个字体家族按用途分别使用，不要再混用 `JetBrainsMono Nerd Font`（旧写法，
默认会落到 Propo）。

## 3. 字体文件来源

| 字体 | 来源 | 路径/包 |
|---|---|---|
| `JetBrainsMono Nerd Font {Mono,Propo}` | 发行版包 | `ttf-jetbrains-mono-nerd` 3.5.1 |
| `CommitMono Nerd Font {Mono,Propo}` | Nerd Fonts v3.5.1 完整包 | `~/.local/share/fonts/nerd-fonts-v3.5.1/CommitMono/` |
| 其余 Nerd Fonts（72 个家族） | 同上（整包解压） | `~/.local/share/fonts/nerd-fonts-v3.5.1/` |
| `MiSans` | 小米字体（本地安装） | `~/.local/share/fonts/MiSans/`（10 个字重） |
| `Noto Sans CJK` / `Noto Color Emoji` | 发行版包 | `noto-fonts-cjk`、`noto-fonts-emoji` |
| `Adwaita Sans/Mono`、`DejaVu`、`Liberation`、`Carlito`、`Hack` | 发行版包 | `adwaita-fonts`、`ttf-dejavu`、`ttf-liberation`、`ttf-carlito`、`ttf-hack` |

安装/刷新：

```bash
sudo pacman -S ttf-jetbrains-mono-nerd noto-fonts-cjk noto-fonts-emoji
# 把 nerd-fonts-v3.5.1/ 和 MiSans/ 放进 ~/.local/share/fonts/
fc-cache -fv
```

### 已不再使用

- `LXGW WenKai Screen`（霞鹜文楷屏幕阅读版）：Neovide 回退字体已换成 `MiSans`，
  系统里也已卸载；
- `JetBrainsMono Nerd Font`（无后缀）：所有配置都改成了显式的 `Mono` / `Propo`。

## 4. 光标与图标

| 项目 | 值 | 说明 |
|---|---|---|
| 光标主题 | `macOS`（另有 `macOS-White`） | `~/.icons/`，约 21 MB，未入库 |
| 光标大小 | 32 | niri `cursor`、`XCURSOR_SIZE` |
| 图标主题 | `Papirus-Dark` | `papirus-icon-theme` |
| GTK 图标 | 继承 kdeglobals | Dolphin/Fcitx 等 KDE 应用共用 |

## 5. 自检

```bash
# 配置里点名的家族是否都在
fc-list : family | sort -u | grep -E "JetBrainsMono Nerd Font (Mono|Propo)|MiSans|CommitMono"

# 实际会解析到哪个文件
fc-match "JetBrainsMono Nerd Font Mono"
fc-match monospace
fc-match "Noto Sans CJK SC"      # 应命中 MiSans，而不是 Noto CJK JP

# 中文是否被正确重定向
fc-match -s "Noto Sans SC" | head -3
```
