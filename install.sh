#!/usr/bin/env bash
# Links every config file in this repo into $HOME. Existing files are kept as *.bak-<time>.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

git ls-files -z -- .bash_profile .bashrc .blerc .clang-format .config .local |
  while IFS= read -r -d '' f; do
    src="$PWD/$f" dest="$HOME/$f"
    [ "$(readlink -f "$dest")" = "$src" ] && continue
    mkdir -p "$(dirname "$dest")"
    if [ -e "$dest" ] || [ -L "$dest" ]; then
      mv "$dest" "$dest.bak-$(date +%s)"
    fi
    ln -s "$src" "$dest"
    echo "linked ~/$f"
  done
