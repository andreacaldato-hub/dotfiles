#!/usr/bin/env bash
# Shorten the pane path shown in the tmux status bar.
# Usage: short-path.sh "/path/to/directory"

path="${1:-}"
home="${HOME:-}"

# Replace the home directory with ~
if [[ -n "$home" ]]; then
  if [[ "$path" == "$home" ]]; then
    path="~"
  elif [[ "$path" == "$home"/* ]]; then
    path="~${path#"$home"}"
  fi
fi

# If the path is still too long, keep only the last two directory names
max="${TMUX_STATUS_PATH_MAX:-40}"
if (( ${#path} > max )); then
  last="${path##*/}"
  parent="${path%/*}"
  parent="${parent##*/}"
  if [[ -n "$parent" && "$parent" != "~" ]]; then
    path="…/$parent/$last"
  else
    path="…/$last"
  fi
fi

printf '%s' "$path"
