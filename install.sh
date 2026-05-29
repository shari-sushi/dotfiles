#!/bin/bash
set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Linking dotfiles from $DOTFILES_DIR ..."

ln -sf "$DOTFILES_DIR/.zshrc" ~/.zshrc
ln -sf "$DOTFILES_DIR/.zshrc.mac" ~/.zshrc.mac
ln -sf "$DOTFILES_DIR/.zshrc.linux" ~/.zshrc.linux

echo "Done! Run: source ~/.zshrc"

# VSCode拡張機能のインストール（オプション）
if command -v code &>/dev/null; then
  echo ""
  read -p "Install VSCode extensions? [y/N]: " answer
  if [[ "$answer" == "y" || "$answer" == "Y" ]]; then
    echo "Installing VSCode extensions..."
    cat "$DOTFILES_DIR/vscode-extensions.txt" | grep -v "^WSL:" | xargs -L1 code --install-extension
    echo "Extensions installed!"
  fi
fi
