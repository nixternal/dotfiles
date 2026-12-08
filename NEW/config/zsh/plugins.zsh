ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
[[ -d $ZINIT_HOME ]] || { mkdir -p ${ZINIT_HOME:h}; git clone https://github.com/zdharma-continuum/zinit.git $ZINIT_HOME }
source $ZINIT_HOME/zinit.zsh

mkdir -p ${XDG_CACHE_HOME:-$HOME/.cache}/zsh
fpath=($ZDOTDIR/completions $fpath)

zinit wait lucid for \
  blockf atpull'zinit creinstall -q .' zsh-users/zsh-completions \
  atload'bindkey "^[[A" history-substring-search-up; bindkey "^[[B" history-substring-search-down; bindkey "^[OA" history-substring-search-up; bindkey "^[OB" history-substring-search-down' zsh-users/zsh-history-substring-search \
  atload"lazyload nvm npm node npx -- 'source ~/.nvm/nvm.sh'" qoomon/zsh-lazyload \
  wbingli/zsh-claudecode-completion \
  OMZP::sudo OMZP::colored-man-pages

export DEJA_ACCEPT_KEY= DEJA_CYCLE_KEY=
zinit ice wait"0" lucid depth=1 pick"deja.plugin.zsh"
zinit light Giammarco-Ferranti/deja

autoload -Uz compinit
compinit -d ${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump
zinit cdreplay -q

zinit wait lucid for \
  atload'[[ -r $ZDOTDIR/catppuccin_mocha-zsh-syntax-highlighting.zsh ]] && source $ZDOTDIR/catppuccin_mocha-zsh-syntax-highlighting.zsh' \
  zsh-users/zsh-syntax-highlighting

if command -v starship >/dev/null; then
  eval "$(starship init zsh)"

  _TRANSIENT_PROMPT="${PROMPT// prompt / prompt --profile transient }"
  _ORIG_PROMPT=$'\n'"$PROMPT"
  _ORIG_RPROMPT="$RPROMPT"
  PROMPT="$_ORIG_PROMPT"


  function _transient_prompt() {
    PROMPT="$_TRANSIENT_PROMPT"
    RPROMPT=""
    zle .reset-prompt
  }

  function _restore_prompt() {
    PROMPT="$_ORIG_PROMPT"
    RPROMPT="$_ORIG_RPROMPT"
  }

  autoload -Uz add-zle-hook-widget add-zsh-hook
  add-zle-hook-widget zle-line-finish _transient_prompt
  add-zsh-hook precmd _restore_prompt
fi
command -v zoxide   >/dev/null && eval "$(zoxide init zsh)"
command -v fzf      >/dev/null && source <(fzf --zsh)
