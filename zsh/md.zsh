# Create a directory and enter it
md() { [[ $# == 1 ]] && mkdir -p -- "$1" && cd -- "$1" }
