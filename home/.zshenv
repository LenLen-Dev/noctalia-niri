# ~/.zshenv — loaded by EVERY zsh (interactive, login, scripts).
# Keep this file minimal and side-effect free: no output, no plugins, no prompt.

typeset -U path

# XDG base directories: fill in only when unset, never override the session.
: "${XDG_CONFIG_HOME:=$HOME/.config}"
: "${XDG_DATA_HOME:=$HOME/.local/share}"
: "${XDG_CACHE_HOME:=$HOME/.cache}"
: "${XDG_STATE_HOME:=$HOME/.local/state}"

# User-local binaries (mise is installed here).
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) path=("$HOME/.local/bin" $path) ;;
esac

export XDG_CONFIG_HOME XDG_DATA_HOME XDG_CACHE_HOME XDG_STATE_HOME
