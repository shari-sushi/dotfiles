
. "$HOME/.local/bin/env"

# OS別設定を読み込む
if [[ "$(uname)" == "Darwin" ]]; then
  [ -f ~/.zshrc.mac ] && source ~/.zshrc.mac
elif [[ "$(uname)" == "Linux" ]]; then
  [ -f ~/.zshrc.linux ] && source ~/.zshrc.linux
fi

# peco 連携（Ctrl+R 履歴検索 / Ctrl+G ブランチ切り替え）
[ -f ~/.zshrc.peco ] && source ~/.zshrc.peco
