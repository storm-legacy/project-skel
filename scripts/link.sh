#!/bin/sh
set -eu

target=$1
link=$2

if [ -L "$link" ]; then
  ln -sfn "$target" "$link"
  echo "updated: $link -> $target"

elif [ -e "$link" ]; then
  echo "skipped: $link exists and is not a symlink" >&2

else
  ln -s "$target" "$link"
  echo "linked: $link -> $target"

fi
