# env.zsh — environment variables for interactive shells only.
# Non-interactive scripts should not inherit these.

export EDITOR="nvim"
export VISUAL="$EDITOR"
export PAGER="less"
export LESS="-FRX"

# bat: match the terminal's Gruvbox palette and use it as the man pager.
if command -v bat >/dev/null 2>&1; then
  export BAT_THEME="gruvbox-dark"
  export BAT_PAGER="less -FRX"
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
fi
