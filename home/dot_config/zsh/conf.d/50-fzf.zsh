export FZF_DEFAULT_OPTS='--color bg:#282c34,bg+:#353b45,fg:#565c64,fg+:#b6bdca,header:#61afef,hl:#61afef,hl+:#61afef,info:#e5c07b,marker:#56b6c2,pointer:#56b6c2,prompt:#e5c07b,spinner:#56b6c2'

[[ -o zle ]] || return

FZF_CTRL_R_COMMAND=
source <(fzf --zsh)
