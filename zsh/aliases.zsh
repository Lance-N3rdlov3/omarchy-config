# Aliases
# Omarchy's bash aliases file is zsh-compatible, so it is sourced directly.

[[ -r "$OMARCHY_PATH/default/bash/aliases" ]] &&
  source "$OMARCHY_PATH/default/bash/aliases"

# ---------------------------------------------------------------------------
# User overrides (loaded after Omarchy's defaults)
# ---------------------------------------------------------------------------

# Config editing (paths point at the new modular layout)
alias zconf="nvim ~/.zsh/.zshrc"
alias uconf="nvim ~/.zsh/"
alias reload="source ~/.zsh/.zshrc"
alias kconf='nvim ~/.config/kitty/kitty.conf'

# Editors
alias vim='nvim'
alias vi='nvim'
alias v='nvim'
alias micro='nvim'
alias nano='nvim'
alias code='code .'
alias vc='code'

# General
alias cl='clear'
alias c='clear'
(( ${+commands[broot]} )) && alias tree='broot'
(( ${+commands[fastfetch]} )) && alias fastfetch='fastfetch --logo-type kitty'
(( ${+commands[brew]} )) && alias rmpkg='brew uninstall'

# Directory navigation
alias ..='cd ..'
alias ...='cd ../..'
alias .3='cd ../../..'
alias .4='cd ../../../..'
alias .5='cd ../../../../..'
alias mkdir='mkdir -p'

# Common use
alias tarnow='tar -acf '
alias untar='tar -zxvf '
alias wget='wget -c '
alias psmem='ps auxf | sort -nr -k 4'
alias psmem10='ps auxf | sort -nr -k 4 | head -10'
alias dir='dir --color=auto'
alias vdir='vdir --color=auto'
(( ${+commands[rg]} )) && alias grep='rg --color=auto'
(( ${+commands[rg]} )) && alias fgrep='rg -F --color=auto'
(( ${+commands[rg]} )) && alias egrep='rg -E --color=auto'
(( ${+commands[hwinfo]} )) && alias hw='hwinfo --short'
alias ip='ip -color'
alias please='sudo'
alias tb='nc termbin.com 9999'
(( ${+commands[cht.sh]} )) && alias helpme='cht.sh --shell'
alias jctl='journalctl -p 3 -xb'

# eza replacements (fixed the broken line continuations from the old zshrc)
if (( ${+commands[eza]} )); then
  alias ls='eza -aG --color=always --group-directories-first --icons --sort type'
  alias la='eza -aG --color=always --group-directories-first --icons'
  alias ll='eza -lG --color=always --group-directories-first --icons'
  alias lt='eza -aT --color=always --group-directories-first --icons --sort name'
  alias l.='eza -ald --color=always --group-directories-first --icons .*'
fi

# bat
if (( ${+commands[bat]} )); then
  alias -g -- --help='--help 2>&1 | bat --language=help --style=plain --paging=never --color always'
  alias cat='bat --style auto --decorations auto --color always'
fi

# zmv helpers
alias zcp='zmv -C'
alias zln='zmv -L'
