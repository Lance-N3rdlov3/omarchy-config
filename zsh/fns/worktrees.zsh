# Git worktree helpers

# Create a new worktree and branch from within the current git directory.
ga() {
  if [[ -z "$1" ]]; then
    echo "Usage: ga [branch name]"
    return 1
  fi

  local branch="$1"
  local base="$(basename "$PWD")"
  local wt_path="../${base}--${branch}"

  git worktree add -b "$branch" "$wt_path"
  (( ${+commands[mise]} )) && mise trust "$wt_path"
  cd "$wt_path"
}

# Remove the worktree and branch from within the active worktree directory.
gd() {
  if (( ${+commands[gum]} )); then
    gum confirm "Remove worktree and branch?" || return
  else
    local reply
    read -r "reply?Remove worktree and branch? (y/N): "
    [[ $reply == [Yy]* ]] || return
  fi

  local cwd base branch root worktree

  cwd="$(pwd)"
  worktree="$(basename "$cwd")"

  # split on the first `--`
  root="${worktree%%--*}"
  branch="${worktree#*--}"

  # Protect against accidentally nuking a non-worktree directory
  if [[ "$root" != "$worktree" ]]; then
    cd "../$root"
    git worktree remove "$cwd" --force || return 1
    git branch -D "$branch"
  fi
}
