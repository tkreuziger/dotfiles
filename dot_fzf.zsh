# Setup fzf
# ---------
# Use the locally installed fzf first. Any packaged (old) fzf does not
# support `fzf --zsh`, so it must not shadow ~/.fzf/bin/fzf.
_fzf_bin="$HOME/.fzf/bin"
path=("$_fzf_bin" ${path:#"$_fzf_bin"})
unset _fzf_bin

source <("$HOME/.fzf/bin/fzf" --zsh)
