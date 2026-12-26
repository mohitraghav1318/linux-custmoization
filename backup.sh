#!/usr/bin/env bash
# Copies the current desktop configs into this repo.
# It only reads from your home folder; it never changes your live configs.
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
src="${XDG_CONFIG_HOME:-$HOME/.config}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/config/niri/dms" "$tmp/config/dms" "$tmp/config/ghostty" "$tmp/zsh"
cp "$src/niri/config.kdl" "$tmp/config/niri/"
for f in "$src"/niri/dms/*.kdl; do
  # colors.kdl is regenerated from the wallpaper
  [ "$(basename "$f")" = colors.kdl ] || cp "$f" "$tmp/config/niri/dms/"
done
cp "$src"/dms/{settings,plugin_settings,plugins.lock}.json "$tmp/config/dms/"
cp "$src/ghostty/config" "$tmp/config/ghostty/"
[ ! -f "$HOME/.zshrc" ] || cp "$HOME/.zshrc" "$tmp/zsh/zshrc"

# This repo is public: stop if anything looks like a key or password.
pattern='gsk_[A-Za-z0-9]{10}|sk-[A-Za-z0-9_-]{16}|gh[pousr]_[A-Za-z0-9]{10}|github_pat_|AIza[A-Za-z0-9_-]{20}|AKIA[A-Z0-9]{16}|-----BEGIN [A-Z ]*PRIVATE KEY|(api_?key|token|secret|password|passwd)"?[[:space:]]*[=:][[:space:]]*["'\'']?[^"'\''[:space:],]{8}'
if hits="$(grep -rniE "$pattern" "$tmp" | cut -d: -f1,2)" && [ -n "$hits" ]; then
  echo "Stopped: possible secrets found, nothing was copied. Check these lines:" >&2
  echo "${hits//$tmp\//  }" >&2
  exit 1
fi

cp -r "$tmp/." "$repo/"
echo "Backup updated. Review it with: git diff"
