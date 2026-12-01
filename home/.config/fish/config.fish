if status is-interactive
    # --- eza replaces ls (with Nerd Font icons) ---
    if type -q eza
        alias ls='eza --icons=always --group-directories-first'
        alias ll='eza -lh --icons=always --group-directories-first'
        alias la='eza -lah --icons=always --group-directories-first'
        alias lt='eza --tree --level=2 --icons=always --group-directories-first'
    end

    # --- bat replaces cat (plain output, no pager) ---
    if type -q bat
        alias cat='bat --style=plain --paging=never'
    end

    # --- mise (dev tool version manager) ---
    if type -q mise
        mise activate fish | source
    end
end
