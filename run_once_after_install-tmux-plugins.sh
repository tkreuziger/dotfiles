#!/bin/sh
# Install tpm and the plugins referenced by ~/.config/tmux/tmux.conf.
set -eu

config_dir="${XDG_CONFIG_HOME:-$HOME/.config}"
tpm_dir="$config_dir/tmux/plugins/tpm"

if [ ! -d "$tpm_dir/.git" ]; then
	mkdir -p "$(dirname "$tpm_dir")"
	git clone --depth 1 https://github.com/tmux-plugins/tpm.git "$tpm_dir"
fi

if [ -x "$tpm_dir/bin/install_plugins" ]; then
	"$tpm_dir/bin/install_plugins"
fi
