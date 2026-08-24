#!/bin/bash
set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Linking dotfiles from $DOTFILES_DIR ..."

ln -sf "$DOTFILES_DIR/.zshrc" ~/.zshrc
ln -sf "$DOTFILES_DIR/.zshrc.mac" ~/.zshrc.mac
ln -sf "$DOTFILES_DIR/.zshrc.linux" ~/.zshrc.linux
ln -sf "$DOTFILES_DIR/.zshrc.peco" ~/.zshrc.peco
ln -sf "$DOTFILES_DIR/.gitconfig" ~/.gitconfig

# VSCode settings.json をOS別パスにリンク
case "$(uname -s)" in
  Darwin) VSCODE_USER_DIR="$HOME/Library/Application Support/Code/User" ;;
  *)      VSCODE_USER_DIR="$HOME/.config/Code/User" ;;
esac
if [ -d "$VSCODE_USER_DIR" ]; then
  mkdir -p "$VSCODE_USER_DIR"
  ln -sf "$DOTFILES_DIR/vscode-settings.json" "$VSCODE_USER_DIR/settings.json"
  ln -sf "$DOTFILES_DIR/vscode-keybindings.json" "$VSCODE_USER_DIR/keybindings.json"
  echo "Linked VSCode settings.json / keybindings.json -> $VSCODE_USER_DIR"
fi

# peco（.zshrc.peco の Ctrl+R / Ctrl+G で使用）
if ! command -v peco &>/dev/null; then
  if command -v brew &>/dev/null; then
    echo "Installing peco ..."
    brew install peco
  else
    echo "peco is not installed. See https://github.com/peco/peco#installation"
  fi
fi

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
