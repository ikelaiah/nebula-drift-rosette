#!/bin/sh
# Download test-only dependencies once. Keep them outside the project.
set -eu
: "${ROSETTE_PLUGINS:?Set ROSETTE_PLUGINS to a test dependency directory}"
mkdir -p "$ROSETTE_PLUGINS"
for lock in tests/ecosystem.lock tests/rosette.lock; do
  while read -r repo revision; do
    path="$ROSETTE_PLUGINS/${repo##*/}"
    if ! git -C "$path" rev-parse --verify HEAD >/dev/null 2>&1; then
      git init -q "$path"
      git -C "$path" fetch -q --depth=1 "https://github.com/$repo.git" "$revision"
      git -C "$path" checkout -q --detach FETCH_HEAD
    fi
    test "$(git -C "$path" rev-parse HEAD)" = "$revision"
  done < "$lock"
done
nvim --headless -u NONE -n -i NONE -l tests/ecosystem.lua
nvim --headless -u NONE -n -i NONE -l tests/plugins.lua
