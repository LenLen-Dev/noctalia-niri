#!/usr/bin/env bash
# Install the noctalia-niri dotfiles into $HOME (or --target DIR).
#
# Default behaviour is deliberately conservative:
#   * every file that would be overwritten is first copied to a timestamped
#     backup directory under the target;
#   * /home/leesyuu in text configs is rewritten to the target path, so the
#     repository can be restored on a machine with a different username;
#   * nothing is deleted.
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SRC="$REPO_DIR/home"
TARGET="${HOME}"
DRY_RUN=0
DO_BACKUP=1
DO_REWRITE=1
SKIP_JB=0
STAMP="$(date +%Y%m%d-%H%M%S)"
OLD_HOME="/home/leesyuu"

usage() {
  cat <<'EOF'
用法: ./install.sh [选项]

选项:
  --target DIR    安装到 DIR（默认: $HOME），主要用于试运行
  --dry-run       只显示会做什么，不写入任何文件
  --no-backup     不备份将被覆盖的现有文件（不建议）
  --no-rewrite    保留配置中的 /home/leesyuu 原路径
  --skip-jb       跳过 .jetbrains-helper 压缩包（公开仓库/不需要补丁时使用）
  -h, --help      显示本帮助

示例:
  ./install.sh --dry-run
  ./install.sh
  ./install.sh --target /tmp/noctalia-niri-test --dry-run
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      [[ $# -ge 2 ]] || { echo "--target 需要一个目录" >&2; exit 2; }
      TARGET="$2"
      shift 2
      ;;
    --dry-run) DRY_RUN=1; shift ;;
    --no-backup) DO_BACKUP=0; shift ;;
    --no-rewrite) DO_REWRITE=0; shift ;;
    --skip-jb) SKIP_JB=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "未知参数: $1" >&2; usage >&2; exit 2 ;;
  esac
done

[[ -d "$SRC" ]] || { echo "找不到 $SRC" >&2; exit 1; }
TARGET="$(realpath -m -- "$TARGET")"
BACKUP_DIR="$TARGET/.config-backup-noctalia-niri/$STAMP"

# Escape a string for use as a sed replacement (delimiter is |).
sed_replacement() {
  printf '%s' "$1" | sed 's/[\\&|]/\\&/g'
}
REPLACEMENT="$(sed_replacement "$TARGET")"

# Only rewrite files that are known to be text and can contain the old path.
needs_rewrite() {
  local rel="$1"
  case "$rel" in
    *.kdl|*.toml|*.conf|*.zsh|*.fish|*.ini|*.css|*.desktop|*.list|*.yaml|*.yml|*.json|*.jsonc|*.md|*.txt|*.vmoptions|*.sh)
      return 0 ;;
    .bashrc|.bash_profile|.zshenv|.zshrc)
      return 0 ;;
    */session-sound|*/scratch-terminal|*/dsh|*/dsh-update|*/dsh-update-node|*/alma|*/convert|*/pnpm)
      return 0 ;;
  esac
  return 1
}

is_text() {
  local src="$1" enc
  [[ -s "$src" ]] || return 0
  enc="$(file -b --mime-encoding "$src" 2>/dev/null || true)"
  [[ "$enc" != "binary" ]]
}

changed=0
backed_up=0
jb_extracted=0
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

echo "源目录 : $SRC"
echo "目标   : $TARGET"
echo "备份   : $([[ $DO_BACKUP -eq 1 ]] && echo "$BACKUP_DIR" || echo "已禁用")"
[[ $DRY_RUN -eq 1 ]] && echo "模式   : dry-run（不会写入）"
echo

while IFS= read -r -d '' src; do
  rel="${src#"$SRC"/}"
  dest="$TARGET/$rel"
  mode="$(stat -c '%a' "$src")"

  use_src="$src"
  if [[ $DO_REWRITE -eq 1 ]] && needs_rewrite "$rel" && is_text "$src"; then
    tmp_file="$tmp_dir/rewrite"
    sed "s|$OLD_HOME|$REPLACEMENT|g" "$src" > "$tmp_file"
    use_src="$tmp_file"
  fi

  if [[ $DRY_RUN -eq 1 ]]; then
    echo "[dry-run] $rel"
    changed=$((changed + 1))
    continue
  fi

  if [[ -e "$dest" || -L "$dest" ]]; then
    if [[ $DO_BACKUP -eq 1 ]]; then
      mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
      cp -a --no-dereference "$dest" "$BACKUP_DIR/$rel"
      backed_up=$((backed_up + 1))
    fi
  fi

  install -D -m "$mode" "$use_src" "$dest"
  changed=$((changed + 1))
done < <(find "$SRC" -type f -print0 | sort -z)

# The JetBrains helper is shipped as a zip outside home/ so the repository
# contains one opaque archive instead of an unpacked tree of jars.
JB_ARCHIVE="$REPO_DIR/extras/jetbrains-helper.zip"
JB_DIR="$TARGET/.jetbrains-helper"
if [[ $SKIP_JB -eq 0 ]]; then
  if [[ ! -f "$JB_ARCHIVE" ]]; then
    echo "警告: 找不到 $JB_ARCHIVE，跳过 JetBrains helper。" >&2
  elif [[ $DRY_RUN -eq 1 ]]; then
    echo "[dry-run] 解压 extras/jetbrains-helper.zip -> $JB_DIR/"
  else
    if [[ -e "$JB_DIR" && $DO_BACKUP -eq 1 ]]; then
      mkdir -p "$BACKUP_DIR"
      cp -a "$JB_DIR" "$BACKUP_DIR/"
      backed_up=$((backed_up + 1))
    fi
    command -v unzip >/dev/null 2>&1 || { echo "需要 unzip 才能解压 $JB_ARCHIVE" >&2; exit 1; }
    unzip -oq "$JB_ARCHIVE" -d "$TARGET"
    jb_extracted=1
  fi
fi

if [[ $DRY_RUN -eq 0 ]]; then
  # 用户脚本每次都恢复可执行位（仓库里带 permission，但 checkout 可能被 umask 影响）
  find "$TARGET/.local/bin" -maxdepth 1 -type f -exec chmod 755 {} + 2>/dev/null || true

  echo
  echo "已安装 $changed 个配置文件，备份 $backed_up 项旧内容。"
  if [[ $jb_extracted -eq 1 ]]; then
    echo "已解压 JetBrains helper -> $JB_DIR/"
  elif [[ $SKIP_JB -eq 1 ]]; then
    echo "已跳过 .jetbrains-helper（--skip-jb）。"
  fi
  if [[ $backed_up -gt 0 ]]; then
    echo "旧内容备份在: $BACKUP_DIR"
  fi

  if command -v niri >/dev/null 2>&1 && [[ -f "$TARGET/.config/niri/config.kdl" ]]; then
    echo
    echo "== 校验 niri 配置 =="
    if niri validate -c "$TARGET/.config/niri/config.kdl"; then
      echo "niri 配置有效。"
    else
      echo "警告: niri 配置校验失败，请检查上面的输出。" >&2
    fi
  fi

  cat <<EOF

后续步骤:
  1. 注销并重新登录 niri（或执行 niri msg action quit --skip-confirmation 后重进）。
  2. 输入法: 重新部署 Rime，例如在 fcitx5 配置工具中点击“重新部署”，
     或执行: fcitx5-remote -r
  3. Noctalia 会重新生成主题模板；首次启动后如需应用，进入
     Noctalia 设置 → 主题，确认配色/模板。
  4. 字体、图标、光标主题不在仓库内，见 README.md 的“依赖与未包含内容”。
EOF
else
  echo
  if [[ $SKIP_JB -eq 0 ]]; then
    echo "[dry-run] 共 $changed 个配置文件，另会解压 extras/jetbrains-helper.zip；未写入、未备份。"
  else
    echo "[dry-run] 共 $changed 个配置文件；已跳过 .jetbrains-helper；未写入、未备份。"
  fi
fi
