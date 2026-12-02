# The only zsh file read from $HOME, for every kind of shell; the rest of
# the config lives in ZDOTDIR.
export ZDOTDIR="$HOME/.config/zsh"
[ -f "$ZDOTDIR/.zshenv" ] && . "$ZDOTDIR/.zshenv"
