HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

setopt EXTENDED_HISTORY       # record timestamps
setopt SHARE_HISTORY          # share across sessions
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

history() {
  if (( $# )); then
    builtin fc -l -t '%m/%d/%y %T' "$@"
  else
    builtin fc -l -t '%m/%d/%y %T' 1
  fi
}

_history_ignore=(
  exit
  'history'
  'history *'
  ls
  'ls *'
  cd
  'cd *'
  pwd
)
HISTORY_IGNORE="(${(j:|:)_history_ignore})"
