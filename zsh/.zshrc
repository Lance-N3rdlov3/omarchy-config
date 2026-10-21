# Modular zsh configuration
# Loaded by the thin ~/.zshrc launcher.

ZSH_CONFIG_DIR="${ZDOTDIR:-$HOME/.zsh}"

# Environment (mirrors Omarchy bash env-bootstrap + envs)
source "$ZSH_CONFIG_DIR/env.zsh"

# Shell options, key bindings, suffix/global aliases, named directories
source "$ZSH_CONFIG_DIR/options.zsh"

# Completion system
source "$ZSH_CONFIG_DIR/completions.zsh"

# Aliases (Omarchy defaults first, then user overrides)
source "$ZSH_CONFIG_DIR/aliases.zsh"

# Tool initialization (starship, zoxide, mise, fzf, ...)
source "$ZSH_CONFIG_DIR/init.zsh"

# Modular functions
for _fn in "$ZSH_CONFIG_DIR"/fns/*.zsh(N); do
  source "$_fn"
done
unset _fn
