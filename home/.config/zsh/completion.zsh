# completion.zsh — completion system, loaded before plugins that use compdef.

# zsh-completions (Arch package) installs its files into
# /usr/share/zsh/site-functions, which is already in the default fpath.
# No extra fpath entry is required.

typeset -U fpath

# Persist the completion dump so it is not rebuilt on every shell start.
_zcompdump_dir="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
[[ -d "$_zcompdump_dir" ]] || mkdir -p "$_zcompdump_dir"

autoload -Uz compinit
compinit -d "$_zcompdump_dir/zcompdump-$ZSH_VERSION"

# Case-insensitive matching, partial words and substring matching.
zstyle ':completion:*' matcher-list \
  'm:{a-zA-Z}={A-Za-z}' \
  'r:|[._-]=* r:|=*' \
  'l:|=* r:|=*'

zstyle ':completion:*' menu select
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}%d%f'
zstyle ':completion:*' squeeze-slashes true
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path "$_zcompdump_dir/zcompcache"

if [[ -n ${LS_COLORS:-} ]]; then
  zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
fi

unset _zcompdump_dir
