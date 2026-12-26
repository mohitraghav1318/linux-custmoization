#!/usr/bin/env bash
# Puts the saved configs back. Existing files are first copied to
# ~/config-before-restore-<date>. Meant for a fresh install.
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="${XDG_CONFIG_HOME:-$HOME/.config}"
old="$HOME/config-before-restore-$(date +%Y-%m-%d-%H%M%S)"

read -rp "This replaces your niri, DMS, Ghostty and zsh configs. Continue? [y/N] " a
[[ "$a" == [yY] ]] || { echo "Cancelled, nothing changed."; exit 0; }

put() { # saved file, live file, name in the safety copy
  if [ -e "$2" ]; then mkdir -p "$(dirname "$old/$3")"; cp -a "$2" "$old/$3"; fi
  mkdir -p "$(dirname "$2")"
  cp "$1" "$2"
}
while IFS= read -r -d '' f; do
  rel="${f#"$repo/config/"}"
  put "$f" "$dest/$rel" "config/$rel"
done < <(find "$repo/config" -type f -print0)
[ ! -f "$repo/zsh/zshrc" ] || put "$repo/zsh/zshrc" "$HOME/.zshrc" zshrc

echo "Configs restored."
[ ! -d "$old" ] || echo "Previous files are in $old"
echo "Next, reinstall the plugins: dms plugins restore \"$repo/config/dms/plugins.lock.json\""
