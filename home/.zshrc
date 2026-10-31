# ~/.zshrc — interactive zsh entry point.
# Keep this file small: the real configuration lives in ~/.config/zsh/*.zsh.

typeset -g ZSH_CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

for _module in env options completion tools aliases plugins; do
  [[ -r "$ZSH_CONFIG_DIR/$_module.zsh" ]] && source "$ZSH_CONFIG_DIR/$_module.zsh"
done
unset _module

# Prompt: Starship (starship.toml is intentionally left untouched).
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# Proxy helpers. Kept "always on" to preserve the previous behaviour;
# use proxy_off / proxy_on to toggle.
if [[ -r "$ZSH_CONFIG_DIR/proxy.zsh" ]]; then
  source "$ZSH_CONFIG_DIR/proxy.zsh"
  proxy_on
fi

# zsh-syntax-highlighting must be sourced LAST, after all aliases, functions
# and widgets have been defined.
if [[ -r /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
