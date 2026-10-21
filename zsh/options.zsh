# Shell options, history, key bindings, suffix/global aliases, named dirs

zmodload zsh/terminfo 2>/dev/null

# History (mirrors Omarchy's histappend/ignoreboth plus the zsh settings)
HISTFILE=~/.zhistory
HISTSIZE=50000
SAVEHIST=10000
setopt append_history        # append instead of overwriting
setopt hist_ignore_all_dups  # remove older duplicate entries
setopt hist_ignore_space     # skip commands starting with a space
setopt hist_ignore_dups      # skip consecutive duplicates

# Shell behavior
setopt glob_dots             # no special treatment for leading dots
setopt no_auto_menu          # require an extra TAB to open the completion menu
setopt correct               # auto-correct mistakes
setopt extended_glob         # extended globbing
setopt no_case_glob          # case-insensitive globbing
setopt rc_expand_param       # array expansion with parameters
setopt no_check_jobs         # no warning about running jobs on exit
setopt numeric_glob_sort     # sort numbers naturally
setopt no_beep
setopt autocd                # bare directory path enters it
setopt auto_pushd
setopt pushd_ignore_dups
setopt pushd_minus
setopt list_types            # visible-stats: show file type indicators
setopt mark_dirs             # trailing slash on directory completions

# Emacs key bindings
bindkey -e

# Start typing + Up/Down: fuzzy search history in the typed direction
if [[ -n "${terminfo[kcuu1]}" ]]; then
  autoload -U up-line-or-beginning-search
  zle -N up-line-or-beginning-search
  bindkey -M emacs "${terminfo[kcuu1]}" up-line-or-beginning-search
  bindkey -M viins "${terminfo[kcuu1]}" up-line-or-beginning-search
  bindkey -M vicmd "${terminfo[kcuu1]}" up-line-or-beginning-search
fi
if [[ -n "${terminfo[kcud1]}" ]]; then
  autoload -U down-line-or-beginning-search
  zle -N down-line-or-beginning-search
  bindkey -M emacs "${terminfo[kcud1]}" down-line-or-beginning-search
  bindkey -M viins "${terminfo[kcud1]}" down-line-or-beginning-search
  bindkey -M vicmd "${terminfo[kcud1]}" down-line-or-beginning-search
fi

# Shift-Tab: move backwards through the completion menu
if [[ -n "${terminfo[kcbt]}" ]]; then
  bindkey -M emacs "${terminfo[kcbt]}" reverse-menu-complete
  bindkey -M viins "${terminfo[kcbt]}" reverse-menu-complete
  bindkey -M vicmd "${terminfo[kcbt]}" reverse-menu-complete
fi

# Backspace / Delete
bindkey -M emacs '^?' backward-delete-char
bindkey -M viins '^?' backward-delete-char
bindkey -M vicmd '^?' backward-delete-char
if [[ -n "${terminfo[kdch1]}" ]]; then
  bindkey -M emacs "${terminfo[kdch1]}" delete-char
  bindkey -M viins "${terminfo[kdch1]}" delete-char
  bindkey -M vicmd "${terminfo[kdch1]}" delete-char
else
  for _seq in "^[[3~" "^[3;5~"; do
    bindkey -M emacs "$_seq" delete-char
    bindkey -M viins "$_seq" delete-char
    bindkey -M vicmd "$_seq" delete-char
  done
  unset _seq
fi

# Alt-Left / Alt-Right: word movement
typeset -g -A key
key[Alt-Left]="${terminfo[kLFT3]}"
if [[ -n "${key[Alt-Left]}" ]]; then
  bindkey -M emacs "${key[Alt-Left]}" backward-word
  bindkey -M viins "${key[Alt-Left]}" backward-word
  bindkey -M vicmd "${key[Alt-Left]}" backward-word
fi
key[Alt-Right]="${terminfo[kRIT3]}"
if [[ -n "${key[Alt-Right]}" ]]; then
  bindkey -M emacs "${key[Alt-Right]}" forward-word
  bindkey -M viins "${key[Alt-Right]}" forward-word
  bindkey -M vicmd "${key[Alt-Right]}" forward-word
fi

# Ctrl+h/j/k/l
bindkey '^h' backward-char
bindkey '^l' forward-char
bindkey '^k' up-line-or-history
bindkey '^j' down-line-or-history

# Space expands history expressions (!!, !$)
bindkey ' ' magic-space

# Accept autosuggestion when the widget exists
zle -l autosuggest-accept >/dev/null 2>&1 && bindkey ',' autosuggest-accept

# Readline (inputrc) equivalents:
#   completion-ignore-case        -> zstyle matcher-list (completions.zsh)
#   colored-stats/visible-stats   -> list-colors + list_types
#   match-hidden-files off        -> zstyle ignored-patterns (completions.zsh)
#   menu-complete on TAB          -> menu select zstyle (completions.zsh)
#   history-search-{back,forward} -> up/down-line-or-beginning-search above

# Suffix aliases: type a filename to open it
(( ${+commands[jless]} )) && alias -s json=jless
(( ${+commands[bat]} )) && alias -s md=bat
(( ${+commands[bat]} )) && alias -s txt=bat
(( ${+commands[bat]} )) && alias -s log=bat
alias -s go=nvim
alias -s rs=nvim
alias -s py=nvim
alias -s js=nvim
alias -s ts=nvim
alias -s html=open

# Global aliases
alias -g NE='2>/dev/null'
alias -g NO='>/dev/null'
alias -g NUL='>/dev/null 2>&1'
(( ${+commands[jq]} )) && alias -g J='| jq'
if (( ${+commands[wl-copy]} )); then
  alias -g C='| wl-copy'
elif (( ${+commands[xclip]} )); then
  alias -g C='| xclip -selection clipboard'
fi

# Named directories (only those that exist)
[[ -d ~/Downloads ]] && hash -d dl=~/Downloads
[[ -d ~/.config ]] && hash -d conf=~/.config
[[ -d ~/.zsh ]] && hash -d zshc=~/.zsh
[[ -d ~/Projects ]] && hash -d pro=~/Projects
[[ -d ~/dot-master ]] && hash -d dot=~/dot-master

# Batch rename
autoload -Uz zmv
