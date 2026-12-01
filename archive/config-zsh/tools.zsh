# tools.zsh — external tool integration.

# mise: language and tool version manager.
# The binary lives in ~/.local/bin (added by ~/.zshenv), not in /usr/bin.
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi
