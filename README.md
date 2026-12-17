# chezmoi dotfiles

Managed by [chezmoi](https://www.chezmoi.io/). Source directory:
`~/.local/share/chezmoi` (this repo). Destination: `$HOME`.

The existing `~/dotfiles` Neovim repository is **not** imported. The
`~/.config/nvim*` entries here are portable symlinks into that repo.

## What is managed

- Shell: `.bashrc`, `.bash_profile`, `.profile`
- Git: `.gitconfig`, `catppuccin.gitconfig`
- Prompt/tooling: starship, fzf, atuin, zoxide, delta
- File listing/syntax: eza theme, bat config + Catppuccin Mocha theme
- TUI: tmux (`tmux.conf`), lazygit, kitty (+ Catppuccin Mocha theme), yazi
- Helpers in `~/.local/bin`: `bat_preview`, `tmux_helper`, `nvi`, `nvc`, `nvp`
- Neovim symlinks: `nvim`, `nvim-ide`, `nvim-commit`, `nvim-prose`, `nvim-shared`

No SSH keys, shell histories, secrets, or generated caches are managed.

`.inputrc` is intentionally not managed: it was removed locally, so any vi-mode
readline setup is left to the machine.

## Common commands

```sh
chezmoi diff                       # review pending changes
chezmoi apply                      # apply managed state
chezmoi edit ~/.bashrc             # edit a managed file (applies on exit if configured)
chezmoi add ~/.some-new-config     # start managing another file
chezmoi update                     # git pull + apply
chezmoi source-path                # print this directory
chezmoi managed                    # list managed targets
```

`chezmoi apply` installs/updates tmux plugins via tpm on first run
(`run_once_after_install-tmux-plugins.sh`).

## Bootstrap tools

Install the configured tools with official installers/source builds (no apt for
the tools themselves):

```sh
~/.local/share/chezmoi/.bootstrap/install-tools.sh
chezmoi apply
```

The script installs: chezmoi, Rust toolchain (if needed), bat, eza, fd, delta,
fzf, starship, zoxide, atuin, and lazygit. `tmux` and `kitty` are expected to be
installed already (they need system libraries / desktop packages).

## Notes

- Catppuccin Mocha is the shared theme across bat, eza, git/delta, lazygit,
  kitty, and tmux.
- The Neovim symlinks require `~/dotfiles` to exist. Clone
  `git@github.com:tkreuziger/neovim-work-config.git` there first if missing.
- `~/.bashrc` uses `{{ .chezmoi.homeDir }}` where an absolute home path was
  hardcoded, and guards the tailscale completion hook when tailscale is absent.
- Target permissions are normalized to 0644/0755 via `umask = 0o22` in
  `.chezmoi.toml.tmpl`.
