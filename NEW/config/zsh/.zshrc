for f in env options history plugins keys aliases functions; do
  [[ -r $ZDOTDIR/$f.zsh ]] && source $ZDOTDIR/$f.zsh
done
unset f

if [[ -r "$HOME/.local/share/deja/init.zsh" ]]; then
  source "$HOME/.local/share/deja/init.zsh"
else
  eval "$(deja init zsh)"
fi
