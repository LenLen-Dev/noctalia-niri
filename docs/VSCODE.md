# VS Code 配置与插件清单

VS Code 只保存**用户级设置**与**插件清单**，不保存 `globalStorage/`、
`workspaceStorage/`、`History/`（含历史缓存与本地项目路径）。

| 内容 | 仓库路径 |
|---|---|
| 用户设置 | `home/.config/Code/User/settings.json` |
| 插件清单（45 个，含版本） | [`docs/vscode-extensions.txt`](vscode-extensions.txt) |

## 用户设置

```json
{
    "security.workspace.trust.enabled": false,
    "workbench.iconTheme": "material-icon-theme",
    "editor.fontFamily": "CommitMono Nerd Font Propo",
    "editor.fontSize": 18,
    "github.copilot.enable": { "*": false, "plaintext": false, "markdown": false, "scminput": false, "python": false },
    "workbench.colorTheme": "Shades of Purple (Super Dark)",
    "workbench.colorCustomizations": {}
}
```

要点：

- 字体是 `CommitMono Nerd Font Propo` **18pt**，与桌面其它应用（JetBrainsMono
  Nerd Font）不同，来自 `~/.local/share/fonts/nerd-fonts-v3.5.1/CommitMono/`；
- 主题 `Shades of Purple (Super Dark)` + `material-icon-theme` 图标；
- 工作区信任（Workspace Trust）关闭——打开任何项目都不再弹受限模式；
- Copilot 全域关闭（只是装了，不参与补全）。

## 插件清单

按用途分组（完整版本见 [vscode-extensions.txt](vscode-extensions.txt)）。

### 语言支持

| 插件 | 说明 |
|---|---|
| `ms-python.python` / `vscode-pylance` / `debugpy` / `vscode-python-envs` | Python 语言服务、调试、虚拟环境管理 |
| `ms-python.autopep8` | 格式化 |
| `njqdev.vscode-python-typehint`、`njpwerner.autodocstring`、`kevinrose.vsc-python-indent`、`mgesbert.python-path`、`cstrap.python-snippets` | Python 类型提示、docstring、缩进、路径补全、片段 |
| `batisteo.vscode-django`、`thebarkman.vscode-djaneiro` | Django / Django 模板 |
| `almenon.arepl`、`dongli.python-preview`、`kaih2o.python-resource-monitor` | 实时求值、预览、资源占用 |
| `ms-vscode.cpptools`（+ `cpp-devtools`、`cpptools-extension-pack`、`cpptools-themes`）、`ms-vscode.cmake-tools` | C/C++ 与 CMake |
| `rust-lang.rust-analyzer` | Rust |
| `mechatroner.rainbow-csv` | CSV 高亮列色 |
| `streetsidesoftware.code-spell-checker` | 拼写检查 |
| `oderwat.indent-rainbow` | 缩进彩虹 |
| `trabpukcip.wolf`、`xirider.livecode` | Wolfram / LiveCode（历史安装） |

### 测试

`hbenl.vscode-test-explorer`、`littlefoxteam.vscode-python-test-adapter`、
`ms-vscode.test-adapter-converter`、`sourcery.sourcery`。

### Git / 项目

`eamodio.gitlens`、`donjayamanne.githistory`、`donjayamanne.git-extension-pack`、
`codezombiech.gitignore`、`ziyasal.vscode-open-in-github`、
`alefragnani.project-manager`、`mintlify.document`（自动生成文档注释）、
`christian-kohler.npm-intellisense`。

### 容器

`ms-azuretools.vscode-containers`、`ms-vscode-remote.remote-containers`。

### 主题与外观

`ahmadawais.shades-of-purple`（当前主题）、`dracula-theme.theme-dracula`（备用）、
`pkief.material-icon-theme`（图标）、`evan-buss.font-switcher`（但目录里残留
`dracula-theme.theme-dracula`、`evan-buss.font-switcher` 两个旧版本目录，
`code --list-extensions` 已不再上报，可手动删除）。

### 语言包

`ms-ceintl.vscode-language-pack-zh-hans` —— 界面中文。

## 导出与恢复

```bash
# 导出（本仓库就是按这个命令生成的）
code --list-extensions --show-versions | sort > docs/vscode-extensions.txt

# 恢复
cut -d@ -f1 docs/vscode-extensions.txt | xargs -n1 code --install-extension
```

插件本体安装在 `~/.vscode/extensions/`（约 1–2 GB），不入库；其余数据在
`~/.vscode-shared/`、`~/.config/Code/{globalStorage,workspaceStorage,History}`，
同样不入库。
