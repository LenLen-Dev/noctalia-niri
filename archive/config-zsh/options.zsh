# options.zsh — shell options, history and input behaviour.

# History ------------------------------------------------------------------
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000

setopt extended_history        # store timestamps
setopt hist_expire_dups_first  # drop duplicates first when trimming
setopt hist_find_no_dups       # skip duplicates during history search
setopt hist_ignore_dups        # ignore consecutive duplicates
setopt hist_ignore_space       # commands starting with a space are not saved
setopt hist_reduce_blanks      # collapse extra whitespace
setopt inc_append_history      # write to the history file immediately
setopt share_history           # share history between open shells

# Interaction --------------------------------------------------------------
setopt autocd                  # type a directory name to cd into it
setopt interactive_comments    # allow comments in interactive shells
setopt no_beep
setopt complete_in_word
setopt always_to_end
setopt menu_complete           # menu-style completion selection
