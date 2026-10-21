# Tool initialization

# Prompt
if (( ${+commands[starship]} )); then
  eval "$(starship init zsh)"
fi

# Tool/version management
if (( ${+commands[mise]} )); then
  eval "$(mise activate zsh)"
fi

# Smarter cd (also used by Omarchy's `cd` alias)
if (( ${+commands[zoxide]} )); then
  eval "$(zoxide init zsh)"
fi

# fzf key bindings + completion (single initialization)
if (( ${+commands[fzf]} )); then
  [[ -r /usr/share/fzf/key-bindings.zsh ]] && source /usr/share/fzf/key-bindings.zsh
  [[ -r /usr/share/fzf/completion.zsh ]] && source /usr/share/fzf/completion.zsh
fi

export FZF_DEFAULT_OPTS=" \
--color=bg+:#414559,bg:#303446,spinner:#F2D5CF,hl:#E78284 \
--color=fg:#C6D0F5,header:#E78284,info:#CA9EE6,pointer:#F2D5CF \
--color=marker:#BABBF1,fg+:#C6D0F5,prompt:#CA9EE6,hl+:#E78284 \
--color=selected-bg:#51576D \
--color=border:#737994"

# Sandboxed command runner (Omarchy init)
if (( ${+commands[try]} )); then
  try() {
    unfunction try
    eval "$(SHELL=/usr/bin/zsh command try init ~/Work/tries)"
    try "$@"
  }
fi

# nvm (optional)
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"

# bun (optional; already installed via mise here)
if (( ${+commands[bun]} )) && [[ -s "$HOME/.bun/_bun" ]]; then
  source "$HOME/.bun/_bun"
fi
