# Directory change hooks

autoload -Uz add-zsh-hook

# Activate a project's .venv when entering its tree
auto_venv() {
  if [[ -n "$VIRTUAL_ENV" && ! -f "$VIRTUAL_ENV/bin/activate" ]]; then
    deactivate
  fi

  [[ -n "$VIRTUAL_ENV" ]] && return

  local dir="$PWD"
  while [[ "$dir" != "/" ]]; do
    if [[ -f "$dir/.venv/bin/activate" ]]; then
      source "$dir/.venv/bin/activate"
      return
    fi
    dir="${dir:h}"
  done
}

# Load a Nix flake development environment when entering its tree
auto_nix() {
  (( ${+commands[nix]} )) || return
  [[ -n "$IN_NIX_SHELL" ]] && return

  local dir="$PWD"
  while [[ "$dir" != "/" ]]; do
    if [[ -f "$dir/flake.nix" ]]; then
      if [[ -f "$dir/.envrc" ]] && (( ${+commands[direnv]} )); then
        command direnv reload >/dev/null 2>&1
      else
        eval "$(nix print-dev-env)"
      fi
      return
    fi
    dir="${dir:h}"
  done
}

# Use the Node version pinned by .nvmrc
auto_nvm() {
  [[ -f .nvmrc ]] || return
  (( ${+functions[nvm]} || ${+commands[nvm]} )) || return
  nvm use
}

# List the directory after changing into it
cd_ls() {
  (( ${+commands[eza]} )) || return
  eza -aG --color=always --group-directories-first --icons always --sort type
}

add-zsh-hook chpwd auto_venv
add-zsh-hook chpwd auto_nix
add-zsh-hook chpwd auto_nvm
add-zsh-hook chpwd cd_ls
