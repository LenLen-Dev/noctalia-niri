#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias grep='grep --color=auto'

# --- eza replaces ls (with Nerd Font icons) ---
if command -v eza >/dev/null 2>&1; then
    alias ls='eza --icons=always --group-directories-first'
    alias ll='eza -lh --icons=always --group-directories-first'
    alias la='eza -lah --icons=always --group-directories-first'
    alias lt='eza --tree --level=2 --icons=always --group-directories-first'
fi

# --- bat replaces cat (plain output, no pager) ---
if command -v bat >/dev/null 2>&1; then
    alias cat='bat --style=plain --paging=never'
fi

PS1='[\u@\h \W]\$ '
