#!/bin/bash
set -e

INSTALL_DIR="$HOME/.super-cd"

echo "Uninstalling super-cd..."

rm -rf "$INSTALL_DIR"

# Clean up from all possible shell configs
for rc in "$HOME/.zshrc" "$HOME/.bashrc" "$HOME/.profile"; do
  if [ -f "$rc" ] && grep -qF "super-cd" "$rc"; then
    sed '/# super-cd/d;/\.super-cd\/super-cd\.sh/d' "$rc" > "$rc.tmp"
    mv "$rc.tmp" "$rc"
    echo "Removed from $rc"
  fi
done

echo "Done! Restart your shell to restore the default cd."
