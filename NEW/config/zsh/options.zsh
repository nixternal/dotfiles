HISTFILE=${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history
HISTSIZE=100000
SAVEHIST=100000
mkdir -p ${HISTFILE:h}
HIST_STAMPS="%m/%d/%y %T"

setopt extended_history share_history inc_append_history
setopt hist_ignore_all_dups hist_save_no_dups hist_find_no_dups
setopt hist_ignore_space hist_reduce_blanks
setopt autocd globdots interactive_comments auto_pushd pushd_ignore_dups

zstyle ':completion:*' menu select
zstyle ':completion:*' special-dirs false
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' 'r:|[._-]=* r:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' rehash true
zstyle ':completion:*' cache-path ${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompcache
