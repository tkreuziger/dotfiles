#!/usr/bin/env bash
# Rebuild bat cache so bat and delta can load custom themes (e.g. Catppuccin).
set -euo pipefail

have() { command -v "$1" >/dev/null 2>&1; }

if ! have bat; then
	exit 0
fi

config_dir="${BAT_CONFIG_DIR:-$HOME/.config/bat}"
if [ ! -d "$config_dir/themes" ]; then
	exit 0
fi

bat cache --build
