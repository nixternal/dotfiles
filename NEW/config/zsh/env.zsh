typeset -U path PATH                 # de-duplicate PATH

. "$HOME/.cargo/env"

path=(
  $HOME/.local/bin
  $HOME/go/bin
  /usr/local/go/bin
  /opt/nvim/bin
  /opt/lilypond/bin
  $HOME/.cargo/bin
  $HOME/.opencode/bin
  $path
)
export github=$HOME/mystuff/dev/github
export dotfiles=$github/dotfiles
path+=($dotfiles/bin)

export EDITOR=nvim VISUAL=nvim
export LESS='-RN'
export GPG_TTY=$TTY
export DEBEMAIL=nixternal@ubuntu.com
export QUILT_PATCHES=debian/patches
export PBUILDFOLDER=$HOME/mystuff/dev/pbuilder
