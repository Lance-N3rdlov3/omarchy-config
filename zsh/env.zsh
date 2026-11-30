# Environment
# Mirrors the Omarchy bash chain: env-bootstrap then envs. Both files are
# POSIX-safe and are sourced directly.

[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] &&
  source /usr/share/omarchy/default/bash/env-bootstrap

[[ -r "$OMARCHY_PATH/default/bash/envs" ]] &&
  source "$OMARCHY_PATH/default/bash/envs"

# GPG agent terminal (zsh exposes $TTY)
export GPG_TTY=$TTY

# Preferred editor (overrides Omarchy's omarchy-launch-editor --inline)
export EDITOR=nvim
export SUDO_EDITOR="$EDITOR"
export VISUAL="$EDITOR"

# Bat: user preference over Omarchy's BAT_THEME=ansi
export BAT_THEME="Catppuccin-frappe"

# eza config location (was a stale macOS path)
export EZA_CONFIG_DIR="$HOME/.config/eza/"

# Man pages in nvim (overrides Omarchy's bat pager)
export MANPAGER='nvim +Man!'

# bun (installed through mise on this machine)
if [[ -d "$HOME/.bun" ]]; then
  export BUN_INSTALL="$HOME/.bun"
  [[ ":$PATH:" != *":$BUN_INSTALL/bin:"* ]] && export PATH="$BUN_INSTALL/bin:$PATH"
fi

# pnpm
if [[ -d "$HOME/.local/share/pnpm" ]]; then
  export PNPM_HOME="$HOME/.local/share/pnpm"
  [[ ":$PATH:" != *":$PNPM_HOME:"* ]] && export PATH="$PNPM_HOME:$PATH"
fi

# x-cmd (optional)
[[ -f "$HOME/.x-cmd.root/X" ]] && source "$HOME/.x-cmd.root/X"
