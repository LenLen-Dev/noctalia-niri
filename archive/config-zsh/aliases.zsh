# aliases.zsh — eza/bat replace the classic tools.
# Use `command ls` / `command cat` (or `\ls` / `\cat`) to reach the originals.

if command -v eza >/dev/null 2>&1; then
  alias ls='eza --icons --group-directories-first'
  alias l='eza --icons --group-directories-first'
  alias ll='eza -l --icons --group-directories-first --git --time-style=long-iso'
  alias la='eza -la --icons --group-directories-first --git --time-style=long-iso'
  alias lt='eza --tree --level=2 --icons --group-directories-first'

  # Only provide `tree` if the real one is not installed.
  if ! command -v tree >/dev/null 2>&1; then
    alias tree='eza --tree --icons --group-directories-first'
  fi
fi

if command -v bat >/dev/null 2>&1; then
  # --paging=never keeps cat-like behaviour; bat auto-disables decorations
  # when the output is piped, so `cat file | grep ...` keeps working.
  alias cat='bat --paging=never'
fi

# --- Docker ---------------------------------------------------------------
if command -v docker >/dev/null 2>&1; then
  alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
  alias dpa='docker ps -a --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
  dlog() { docker logs -f --tail 200 "$1"; }
  dex()  { docker exec -it "$1" "${2:-sh}"; }
fi

# --- Maven ----------------------------------------------------------------
if command -v mvn >/dev/null 2>&1; then
  alias mvnq='mvn -q'
  # usage: mvnskip package / mvnskip install ...
  alias mvnskip='mvn -DskipTests'
fi

# --- Node package managers ------------------------------------------------
if command -v npm >/dev/null 2>&1; then
  alias nr='npm run'
fi
if command -v pnpm >/dev/null 2>&1; then
  alias pnr='pnpm run'
fi
