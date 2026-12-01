# 未包含内容与原因

本仓库是**配置快照**，不是整个 `$HOME` 的镜像。以下内容被有意排除。

## Rime / 输入法

| 路径 | 大小 | 原因 |
|---|---:|---|
| `~/.local/share/fcitx5/rime/build/` | 约 130 MB | Rime 编译缓存，部署时自动重建 |
| `~/.local/share/fcitx5/rime/*.userdb/` | 约 250 KB | 个人学习记录、输入统计，含 LevelDB 锁文件 |
| `~/.local/share/fcitx5/rime/sync/` | 约 6.8 MB | 同步快照，可从用户数据重建 |
| `~/.local/share/fcitx5/rime/wanxiang-lts-zh-hans.gram` | 约 399 MB | 语法模型，超过 GitHub 单文件 100 MB 限制 |
| `~/.local/share/fcitx5/rime/installation.yaml` | 207 B | 机器安装 UUID，不应跨机复制 |

已包含 `dicts/`、`wanxiang_reverse.dict.yaml`、`lua/`、`opencc/`，所以主要
词库和脚本是可用的；只缺语法模型和个人学习记录。

如果确实需要完整还原（包括语法模型）：

```bash
# 方式一：从上游安装同版本万象，获得 .gram 和完整词库
# 方式二：把本机文件作为 Git LFS 对象或 Release 附件单独保存
git lfs track '*.gram'
```

## 会话 / 状态

| 路径 | 原因 |
|---|---|
| `~/.config/session/dolphin_*` | 上次打开的标签页，包含个人文件路径 |
| `~/.local/state/noctalia/recently_used.json` | 最近使用记录 |
| `~/.local/state/noctalia/usage_counts.json` | 使用频率统计 |
| `~/.local/state/noctalia/notification_history.json` | 通知历史 |
| `~/.cache/noctalia/` | 日志与缩略图缓存 |
| `~/.config/niri/config.kdl.bak-*`、`config.kdl.example` | 历史备份/上游示例 |
| `~/.config/kitty/*.bak*` | 历史备份（`current-theme.conf` 现在已被 `kitty.conf` include，**已纳入**） |
| `~/.config/mark-shot/{selection-history,annotation-state}.json`、`*.lock` | 截图选区历史与运行时锁 |
| `~/.config/fish/fish_variables` | fish 通用变量（含历史路径、PATH 缓存） |
| `~/.config/fastfetch/.git/` | 上游主题仓库的 clone 元数据 |
| `~/.local/state/noctalia/plugins/`、`plugin-cache/` | 插件下载缓存 |

## 授权与密钥

| 路径 | 原因 |
|---|---|
| `~/.config/JetBrains/*/*.key` | IDE/插件授权文件 |
| `~/.config/JetBrains/*/plugin_*.license` | 插件 license |
| `~/.config/JetBrains/*/*.db` | IDE 内部状态数据库 |
| `~/.ssh/` | 不存在，且不应备份 |
| shell history（`.zsh_history`、`.bash_history`、`fish_history`） | 可能含命令中的敏感信息 |
| `plugin_store.recommendation_secret`（`state.toml` 内一行） | 插件商店账号侧凭据字段，提交前用 `grep -v` 剥离 |

`extras/jetbrains-vmoptions/` 只保存了当前的 `-javaagent` 行；安装器不会
自动覆盖 IDE 的 `*.vmoptions`，请手动合并。

## 桌面素材

| 路径 | 大小 | 原因 |
|---|---:|---|
| `~/.icons/macOS/` | 21 MB | 第三方光标主题，未打包；niri 会回退到系统光标 |
| `~/.local/share/fonts/`、系统字体 | **8.6 GB**（Nerd Fonts v3.5.1 整包 + MiSans） | 字体授权与体积；见 [FONTS.md](FONTS.md) |
| `~/.local/share/icons/` | — | 图标主题由 `papirus-icon-theme` 提供 |
| `~/Pictures/` 中壁纸以外的图片 | — | 个人文件 |

## 应用数据

- `~/.config/Code/User/settings.json` **已纳入**，其余 `globalStorage/`、
  `workspaceStorage/`、`History/`、`snippets/`、`~/.vscode/extensions/` 不入库；
  插件清单用 `docs/vscode-extensions.txt` 代替；
- `~/.config/chromium/`、`~/.config/QQ/`、`~/.config/alma*`、`~/.config/Folia/`：
  应用数据与缓存；
- `~/.config/JetBrains/` 的插件、索引、授权；
- `~/.local/share/applications/` 中由软件包生成的 `.desktop`；
- `~/.config/autostart/FlClash.desktop`：旧版本遗留；当前自启项
  `Clash Verge.desktop` 已纳入；
- `~/.config/mise/` 只保存了 `config.toml`，不包含 mise 安装的运行时；
- `~/.local/share/wowtype/dicts/`（WowType 词库，约几百 MB）只保留配置
  `conf/wowtype.conf`，词库不入库；
- `~/.local/share/dsh/`、`~/.local/opt/{alma,imagemagick}/`：自带运行时与二进制。

## 归档而非删除：`archive/`

2026-11 起本机默认 shell 从 zsh 改为 fish（`$SHELL=/usr/bin/fish`，zsh 已从系统卸载），
所以原来的 `~/.zshenv`、`~/.zshrc`、`~/.config/zsh/*` 被移动到仓库的 `archive/`：

- 保留完整内容与 git 历史，方便以后回退；
- `install.sh` 只遍历 `home/`，**不会**把它们装回 `$HOME`；
- 如果确实要恢复 zsh：把 `archive/.zshenv`、`archive/.zshrc` 拷回 `$HOME`，
  `archive/config-zsh/` 拷回 `~/.config/zsh/`，再 `pacman -S zsh`。

## 如何扩展

如果希望把某个排除项也纳入版本管理：

```bash
# 例如补上 Rime 语法模型（需要 Git LFS）
git lfs install
git lfs track '*.gram'
cp ~/.local/share/fcitx5/rime/wanxiang-lts-zh-hans.gram \
   home/.local/share/fcitx5/rime/
git add .gitattributes home/.local/share/fcitx5/rime/wanxiang-lts-zh-hans.gram
```

或者把大文件放到 GitHub Release，README 中给出下载命令。
