#!/usr/bin/env bash
# Bootstrap terminal tools for this chezmoi setup.
# Prefers official installers / source builds over apt.
set -euo pipefail

BIN_DIR="${XDG_BIN_HOME:-$HOME/.local/bin}"
CARGO_BIN="${CARGO_HOME:-$HOME/.cargo}/bin"

mkdir -p "$BIN_DIR"
export PATH="$BIN_DIR:$CARGO_BIN:$PATH"

have() { command -v "$1" >/dev/null 2>&1; }
log() { printf '\n==> %s\n' "$*"; }

install_chezmoi() {
	if have chezmoi; then
		return
	fi
	log "Installing chezmoi"
	sh -c "$(curl -fsLS https://get.chezmoi.io/lb)"
	export PATH="$BIN_DIR:$PATH"
}

install_rust() {
	if have cargo; then
		return
	fi
	log "Installing rustup (minimal toolchain)"
	curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal
	# shellcheck disable=SC1090
	. "${CARGO_HOME:-$HOME/.cargo}/env"
	export PATH="$CARGO_BIN:$PATH"
}

cargo_install() {
	local crate="$1" bin="${2:-$1}"
	if have "$bin"; then
		log "Skipping $bin (already installed)"
		return
	fi
	log "Installing $crate (provides $bin)"
	cargo install --locked "$crate"
}

build_bat_cache() {
	if ! have bat; then
		return
	fi
	local config_dir="${BAT_CONFIG_DIR:-$HOME/.config/bat}"
	if [ ! -d "$config_dir/themes" ]; then
		log "Skipping bat cache build (no $config_dir/themes yet; run after chezmoi apply)"
		return
	fi
	log "Building bat theme cache (needed by bat and delta syntax highlighting)"
	BAT_CONFIG_DIR="$config_dir" bat cache --build
}

# The Ubuntu bat package installs a `batcat` binary and often a `bat` symlink
# in ~/.local/bin. Remove that shim so the non-apt Cargo build is used.
remove_apt_bat_shim() {
	local shim="$BIN_DIR/bat"
	if [ -L "$shim" ] && [ "$(readlink "$shim")" = "/usr/bin/batcat" ]; then
		log "Removing apt bat shim $shim"
		rm -f "$shim"
	fi
}

install_fzf() {
	local fzf_dir="$HOME/.fzf"
	if [ -x "$fzf_dir/bin/fzf" ]; then
		log "Skipping fzf (already installed in $fzf_dir)"
		return
	fi
	log "Installing fzf from source"
	git clone --depth 1 https://github.com/junegunn/fzf.git "$fzf_dir"
	# Generate key-binding/completion files, but leave shell rc files to chezmoi.
	"$fzf_dir/install" --key-bindings --completion --no-update-rc
}

install_starship() {
	if have starship; then
		log "Skipping starship (already installed)"
		return
	fi
	log "Installing starship"
	curl -sS https://starship.rs/install.sh | sh -s -- -y -b "$BIN_DIR"
}

install_zoxide() {
	if have zoxide; then
		log "Skipping zoxide (already installed)"
		return
	fi
	log "Installing zoxide"
	curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh |
		sh -s -- --bin-dir "$BIN_DIR"
}

install_atuin() {
	if [ -x "$HOME/.atuin/bin/atuin" ]; then
		log "Skipping atuin (already installed)"
		return
	fi
	log "Installing atuin"
	sh -c "$(curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh)"
}

install_blesh() {
	local ble_dir="$HOME/.local/share/blesh"
	if [ -f "$ble_dir/ble.sh" ]; then
		log "Skipping ble.sh (already installed)"
		return
	fi
	log "Installing ble.sh"
	curl -fsSL https://github.com/akinomyoga/ble.sh/releases/download/nightly/ble-nightly.tar.xz |
		tar -xJf - -C /tmp
	bash /tmp/ble-nightly/ble.sh --install "$HOME/.local/share"
	rm -rf /tmp/ble-nightly
}

install_lazygit() {
	if have lazygit; then
		log "Skipping lazygit (already installed)"
		return
	fi
	local version asset arch
	version="$(curl -fsSL https://api.github.com/repos/jesseduffield/lazygit/releases/latest |
		grep -o '"tag_name": *"[^"]*"' | head -1 | cut -d '"' -f 4)"
	version="${version#v}"
	case "$(uname -m)" in
	x86_64 | amd64) arch=x86_64 ;;
	aarch64 | arm64) arch=arm64 ;;
	*)
		log "Unsupported architecture for lazygit: $(uname -m)"; return
		;;
	esac
	asset="lazygit_${version}_Linux_${arch}.tar.gz"
	log "Installing lazygit $version"
	curl -fsSL "https://github.com/jesseduffield/lazygit/releases/download/v${version}/${asset}" |
		tar -xz -C "$BIN_DIR" lazygit
}

install_bookokrat() {
    if have bookokrat; then
        log "Skipping bookokrat (already installed)"
        return
    fi

    cargo install bookokrat
}

install_tmux() {
	if have tmux; then
		log "Skipping tmux (already installed)"
		return
	fi
	log "tmux not found"
	cat <<'EOF'
  tmux needs libevent/ncurses development headers to build from source.
  Install it from source or with your distribution package manager, then rerun
  `chezmoi apply` to install the configured plugins via tpm.
EOF
}

main() {
	install_chezmoi
	install_rust
	remove_apt_bat_shim

	cargo_install eza
	cargo_install bat
	cargo_install fd-find fd
	cargo_install git-delta delta

	install_fzf
	install_starship
	install_zoxide
	install_atuin
	install_lazygit
	install_tmux
	install_blesh
    install_bookokrat

	build_bat_cache

	log "Done. Run: chezmoi apply"
}

main "$@"
