#!/bin/bash
set -e

INSTALL_DIR="$HOME/.super-cd"
SOURCE_LINE='source "$HOME/.super-cd/super-cd.sh"'

echo "Installing super-cd..."

mkdir -p "$INSTALL_DIR"
cp super-cd.sh "$INSTALL_DIR/super-cd.sh"

# Detect shell config file
if [ -n "$ZSH_VERSION" ] || [ "$(basename "$SHELL")" = "zsh" ]; then
  SHELL_RC="$HOME/.zshrc"
elif [ -n "$BASH_VERSION" ] || [ "$(basename "$SHELL")" = "bash" ]; then
  SHELL_RC="$HOME/.bashrc"
else
  SHELL_RC="$HOME/.profile"
fi

# Add source line if not already present
if ! grep -qF "super-cd" "$SHELL_RC" 2>/dev/null; then
  printf '\n# super-cd\n%s\n' "$SOURCE_LINE" >> "$SHELL_RC"
  echo "Added to $SHELL_RC"
else
  echo "Already configured in $SHELL_RC"
fi

echo "Done! Restart your shell or run: source $SHELL_RC"
