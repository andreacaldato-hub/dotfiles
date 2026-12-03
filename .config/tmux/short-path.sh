#!/usr/bin/env bash
# Shorten the pane path shown in the tmux status bar.
# Usage: short-path.sh [--with-git] "/path/to/directory"

with_git=0
if [[ "${1:-}" == "--with-git" ]]; then
  with_git=1
  shift
fi

orig_path="${1:-}"
path="$orig_path"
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

if (( with_git )) && [[ -n "$orig_path" && -d "$orig_path" ]]; then
  branch="$(git -C "$orig_path" rev-parse --abbrev-ref HEAD 2>/dev/null || true)"
  if [[ -n "$branch" ]]; then
    printf ' #[fg=terminal]on #[fg=magenta] %s' "$branch"
  fi
fi
