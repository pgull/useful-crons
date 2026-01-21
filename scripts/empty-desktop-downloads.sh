#!/bin/zsh
set -euo pipefail

trash_dir="$HOME/.Trash"
mkdir -p "$trash_dir"

timestamp() {
  date +%Y%m%d-%H%M%S
}

move_to_trash() {
  local src="$1"
  local base
  local dest
  local ts
  local i

  base="${src:t}"
  dest="$trash_dir/$base"

  if [[ ! -e "$dest" ]]; then
    mv "$src" "$dest"
    return
  fi

  ts="$(timestamp)"
  i=1
  while :; do
    dest="$trash_dir/${base}-${ts}-${i}"
    if [[ ! -e "$dest" ]]; then
      mv "$src" "$dest"
      return
    fi
    i=$((i + 1))
  done
}

clean_dir() {
  local dir="$1"
  [[ -d "$dir" ]] || return 0

  while IFS= read -r -d '' item; do
    move_to_trash "$item"
  done < <(find "$dir" -mindepth 1 -maxdepth 1 -print0)
}

clean_dir "$HOME/Downloads"
clean_dir "$HOME/Desktop"
