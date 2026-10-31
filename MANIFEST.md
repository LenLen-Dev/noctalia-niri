# 快照清单

- 生成时间：2026-10-31 17:25 CST
- 主机/用户：Arch Linux / `leesyuu`
- 文件数：184（不含 `SHA256SUMS`）
- 工作区大小：约 68M
- 最大文件：`./home/.local/share/fcitx5/rime/dicts/jichu.dict.yaml`（48M）

## 版本

| 组件 | 版本 |
|---|---|
| niri | 26.04 (v26.04-232-gfcbc971c) |
| Noctalia | 5.4.0 |
| kitty | 0.49.2 |
| Neovide | 0.16.2 |
| Neovim | 0.12.6 |
| fcitx5 | 5.1.23 |
| btop | 1.4.7 |

## 内容统计

| 目录/文件 | 文件数 | 大小 |
|---|---:|---:|
| `home/.config` | 68 | 344K |
| `home/.local/share/fcitx5/rime` | 89 | 67M |
| `home/.local/share/noctalia` | 3 | 68K |
| `home/.local/state/noctalia` | 3 | 12K |
| `home/.local/bin` | 2 | 8.0K |
| `home/Pictures` | 1 | 36K |
| `extras` | 3 | 416K |
| `docs` | 1 | 4.0K |
| `extras/jetbrains-helper.zip` | 1 | 408K |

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
