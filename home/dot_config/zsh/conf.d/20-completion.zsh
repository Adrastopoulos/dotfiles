typeset -U fpath
fpath=("$XDG_DATA_HOME/zsh/site-functions" $fpath)

[[ -d $XDG_CACHE_HOME/zsh ]] || mkdir -p "$XDG_CACHE_HOME/zsh"
autoload -U compinit && compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"
