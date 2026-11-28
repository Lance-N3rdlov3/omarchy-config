# ZLE widgets

# Terminal application mode (arrow/function keys)
if (( ${+terminfo[smkx]} && ${+terminfo[rmkx]} )); then
  autoload -Uz add-zle-hook-widget
  zle_application_mode_start() { echoti smkx }
  zle_application_mode_stop() { echoti rmkx }
  add-zle-hook-widget -Uz zle-line-init zle_application_mode_start
  add-zle-hook-widget -Uz zle-line-finish zle_application_mode_stop
fi

# Edit the current command line in $EDITOR (Ctrl+X Ctrl+E)
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

# Clear screen and scrollback while keeping the command buffer (Ctrl+X Ctrl+L)
clear-screen-and-scrollback() {
  echoti civis >"$TTY"
  printf '%b' '\e[H\e[2J\e[3J' >"$TTY"
  echoti cnorm >"$TTY"
  zle redisplay
}
zle -N clear-screen-and-scrollback
bindkey '^X^L' clear-screen-and-scrollback

# Copy the current command buffer to the clipboard
copy-buffer-to-clipboard() {
  if (( ${+commands[wl-copy]} )); then
    echo -n "$BUFFER" | wl-copy
  elif (( ${+commands[xclip]} )); then
    echo -n "$BUFFER" | xclip -selection clipboard
  else
    zle -M "No clipboard tool found"
    return 1
  fi
  zle -M "Copied to clipboard"
}
zle -N copy-buffer-to-clipboard
