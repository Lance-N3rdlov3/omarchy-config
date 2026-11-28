# Colorized --help output
help() {
  if (( ${+commands[bat]} )); then
    "$@" --help | bat --style=auto --paging=auto --color=always
  else
    "$@" --help | cat
  fi
}
