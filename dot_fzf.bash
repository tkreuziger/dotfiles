# Setup fzf
# ---------
# Use the locally installed fzf first. Ubuntu's packaged fzf 0.29 does not
# support `fzf --bash`, so it must not shadow ~/.fzf/bin/fzf.
_fzf_bin="$HOME/.fzf/bin"
PATH=":${PATH}:"
PATH="${PATH//:${_fzf_bin}:/:}"
PATH="${PATH#:}"
PATH="${PATH%:}"
PATH="${_fzf_bin}${PATH:+:$PATH}"
unset _fzf_bin

eval "$("$HOME/.fzf/bin/fzf" --bash)"
