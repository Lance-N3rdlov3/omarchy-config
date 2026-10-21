# Completion system

autoload -Uz compinit
compinit

# Case-insensitive, colored completions
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' rehash true
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' completer _expand _complete _ignored _approximate
zstyle ':completion:*' menu select
zstyle ':completion:*' select-prompt '%SScrolling active: current selection at %p%s'
zstyle ':completion:*:descriptions' format '%U%F{cyan}%d%f%u'

# Speed up completions
zstyle ':completion:*' accept-exact '*(N)'
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.cache/zcache

# alias-finder zstyles (inherited from the old zshrc)
zstyle ':omz:plugins:alias-finder' autoload yes
zstyle ':omz:plugins:alias-finder' longer yes
zstyle ':omz:plugins:alias-finder' exact yes
zstyle ':omz:plugins:alias-finder' cheaper yes

# Hide individual omarchy-* binaries; the unified dispatcher is the entry point
zstyle ':completion:*:commands' ignored-patterns 'omarchy-*'

# ---------------------------------------------------------------------------
# Omarchy completion
# Omarchy ships a bash completion (bash/completions). This is a native zsh
# port of the same logic: it walks the omarchy-* dispatcher scripts and the
# "# omarchy:args=" metadata they carry.
# ---------------------------------------------------------------------------
_omarchy() {
  local -a candidates files spec alts
  local -A seen
  local omarchy_path bin_dir prefix part file base rest next
  local command_prefix command_path args alt token value actual opt
  local -i i n j current_arg_index first_arg_index matched

  omarchy_path=${commands[omarchy]:-}
  [[ -n $omarchy_path ]] || return 1
  bin_dir=${omarchy_path:A:h}
  [[ -d $bin_dir ]] || return 1

  prefix=omarchy
  for (( i = 2; i < CURRENT; i++ )); do
    part=${words[i]}
    [[ -z $part || $part == -* ]] && continue
    prefix+="-$part"
  done

  files=("$bin_dir/$prefix"-*(N))
  for file in "${files[@]}"; do
    [[ -f $file && -x $file ]] || continue
    base=${file:t}
    rest=${base#"$prefix"-}
    next=${rest%%-*}
    [[ -n $next && -z ${seen[$next]-} ]] || continue
    seen[$next]=1
    candidates+=("$next")
  done

  if (( CURRENT == 2 )); then
    candidates+=("commands")
  fi

  if [[ ${words[2]-} == commands ]] && (( CURRENT > 2 )); then
    candidates+=(--all --json --markdown --check)
  fi

  if (( ${#candidates} == 0 )); then
    for (( n = CURRENT - 1; n >= 1; n-- )); do
      command_prefix=omarchy
      for (( j = 2; j <= n; j++ )); do
        part=${words[j]}
        [[ -z $part || $part == -* ]] && continue
        command_prefix+="-$part"
      done
      command_path="$bin_dir/$command_prefix"
      if [[ -x $command_path ]]; then
        first_arg_index=$(( n + 1 ))
        break
      fi
    done

    if [[ -n ${command_path-} && -x $command_path ]]; then
      args=$(grep -m 1 '^# omarchy:args=' "$command_path" 2>/dev/null)
      args=${args#*omarchy:args=}
      current_arg_index=$(( CURRENT - first_arg_index ))

      alts=("${(@f)${args// | /$'\n'}}")
      for alt in "${alts[@]}"; do
        [[ -n $alt ]] || continue
        spec=(${=alt})
        matched=1

        for (( j = 1; j <= current_arg_index; j++ )); do
          token=${spec[j]-}
          actual=${words[first_arg_index + j - 1]-}
          if [[ -z $token ]]; then
            matched=0
            break
          fi
          if [[ $token == '<'*'>' || $token == '['*']' ]]; then
            value=${token#<}
            value=${value#\[}
            value=${value%>}
            value=${value%\]}
            if [[ $value == *'|'* ]]; then
              [[ " ${value//|/ } " == *" $actual "* ]] || matched=0
            fi
          elif [[ $token != "$actual" ]]; then
            matched=0
          fi
          (( matched )) || break
        done
        (( matched )) || continue

        token=${spec[current_arg_index + 1]-}
        [[ -n $token ]] || continue

        if [[ $token == '<'*'>' || $token == '['*']' ]]; then
          value=${token#<}
          value=${value#\[}
          value=${value%>}
          value=${value%\]}
          if [[ $value == *'|'* ]]; then
            for opt in ${(s:|:)value}; do
              [[ -n ${seen[$opt]-} ]] && continue
              seen[$opt]=1
              candidates+=("$opt")
            done
          fi
        else
          [[ -n ${seen[$token]-} ]] && continue
          seen[$token]=1
          candidates+=("$token")
        fi
      done
    fi
  fi

  (( ${#candidates} )) || return 1
  compadd -- "${candidates[@]}"
}

if (( ${+commands[omarchy]} )); then
  compdef _omarchy omarchy
fi
