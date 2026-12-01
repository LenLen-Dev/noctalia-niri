# 快照清单

- 生成时间：2026-12-01 21:30 CST（第二次快照；第一次为 2026-10-31 17:25）
- 主机/用户：Arch Linux / `leesyuu`
- 文件数：223（不含 `SHA256SUMS` 自身）
- 工作区大小：约 68M
- 最大文件：`./home/.local/share/fcitx5/rime/dicts/jichu.dict.yaml`（49,485,530 B ≈ 47.2 MiB）

## 版本

| 组件 | 版本 |
|---|---|
| niri | 26.04 (8ed0da4) |
| Noctalia | 5.6.0 |
| kitty | 0.51.1 |
| Neovide | 0.16.2 |
| Neovim | 0.12.6 |
| fcitx5 | 5.1.24 |
| btop | 1.4.8 |
| fastfetch | 2.72.0 |
| fish | 4.9.3 |
| mark-shot | 0.2.6 |
| VS Code 插件 | 45 个（见 `docs/vscode-extensions.txt`） |

## 内容统计

| 目录/文件 | 文件数 | 大小 |
|---|---:|---:|
| `home/.config` | 74 | 392K |
| `home/.local/share/fcitx5/rime` | 105 | 67M |
| `home/.local/state/noctalia` | 3 | 12K |
| `home/.local/share/noctalia` | 3 | 68K |
| `home/.local/bin` | 8 | 32K |
| `home/Pictures` | 1 | 36K |
| `extras` | 3 | 416K |
| `docs` | 5 | 32K |
| `archive`（旧 zsh 配置，仅存档） | 9 | 36K |

`docs/` 内 5 个文件：

| 文件 | 内容 |
|---|---|
| `docs/EXCLUSIONS.md` | 未包含内容与原因 |
| `docs/FONTS.md` | 字体清单：字体栈、各应用引用、来源、已弃用 |
| `docs/SCRIPTS.md` | `~/.local/bin` 脚本、niri 调用的外部命令、会话启动项 |
| `docs/VSCODE.md` | VS Code 用户设置说明与插件分组 |
| `docs/vscode-extensions.txt` | 45 个插件及版本（`code --list-extensions --show-versions`） |

## 本次同步（2026-12-01）

新增：

- `home/.config/fish/`（`config.fish`、`conf.d/00-local-bin.fish`）——默认 shell 改为 fish；
- `home/.config/fontconfig/fonts.conf`——JetBrainsMono Nerd Font + MiSans 全局字体栈；
- `home/.config/fastfetch/`、`home/.config/bat/config`——终端美化；
- `home/.config/mark-shot/config.json`——截图/标注/OCR；
- `home/.config/Code/User/settings.json`——VS Code 用户设置；
- `home/.config/autostart/Clash Verge.desktop`；
- `home/.config/kitty/current-theme.conf`——Gruvbox Material Dark Hard（`kitty.conf` 现 include）；
- `home/.config/fcitx5/conf/{classicui,wowtype}.conf`；
- 14 个 Rime `*.custom.yaml` / `user.dict.yaml` / `README.md` / `AGENTS.md` / `custom/赞赏.jpg`；
- `home/.local/bin/{dsh,dsh-update,dsh-update-node,pnpm,convert,alma}`。

更新：`.bashrc`、niri `config.kdl`（eDP-2、mark-shot 绑定、JetBrains/arch-updater 窗口规则）、
`kitty.conf`（JetBrainsMono Nerd Font Mono 13 + fish）、`neovide/config.toml`、
`kdeglobals` / `qt6ct` / `gtk-{3,4}`（字体改为 JetBrainsMono Nerd Font Propo/Mono）、
`mise/config.toml`（java=temurin-27，去掉 gradle/node/pnpm）、`mimeapps.list`、
`btop.conf`、Noctalia `settings.toml`/`state.toml`、nvim 三处、Rime `default.yaml`/`user.yaml`/`wanxiang.custom.yaml`。

归档：`.zshenv`、`.zshrc`、`.config/zsh/*` → `archive/`（不再由 `install.sh` 安装）。

剥离：`state.toml` 中 `plugin_store.recommendation_secret` 一行。

## 校验

`SHA256SUMS` 包含除自身外所有文件的 SHA-256：

```bash
sha256sum -c SHA256SUMS
```

## 说明

- 配置中的 `/home/leesyuu` 会在安装时由 `install.sh` 重写为目标路径。
- JetBrains helper 以 `extras/jetbrains-helper.zip` 压缩包保存，
  安装时解压到 `~/.jetbrains-helper/`，建议仅放在 Private 仓库。
- Rime 语法模型 `wanxiang-lts-zh-hans.gram`（约 399 MB）未包含。
- 字体文件（约 8.6 GB）与 VS Code 插件本体（约 1–2 GB）未包含。
