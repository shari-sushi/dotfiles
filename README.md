# dotfiles

VSCode / シェル環境のデバイス間共通化用 dotfiles。

## セットアップ

```bash
./install.sh
```

`install.sh` が以下を symlink します（既存ファイルは上書き）。

| リンク元 (repo) | リンク先 |
| --- | --- |
| `.zshrc` / `.zshrc.mac` / `.zshrc.linux` | `~/.zshrc` ほか |
| `.gitconfig` | `~/.gitconfig` |
| `vscode-settings.json` | OS別: mac=`~/Library/Application Support/Code/User/settings.json` / Linux・WSL=`~/.config/Code/User/settings.json` |

VSCode 拡張機能はインストール時に対話で導入可（`vscode-extensions.txt`）。

## 共通化の方針

### シェル (.zshrc)

共通の `.zshrc` が OS を判定して `.zshrc.mac` / `.zshrc.linux` を `source` する分割方式。
端末固有の設定は gitignore 対象の `~/.zshrc.local` に書く。

### VSCode (vscode-settings.json)

⚠️ **単一ファイルを全デバイスで共有する方式**（OS別分割はしていない）。

VSCode の `settings.json` には zsh の `source` のようなインクルード機構がないため、
`.zshrc` のような共通＋OS別の分割はできず、1ファイルを全デバイスで共有している。

そのため **device 固有の設定も他デバイスに伝播する**。変更時に注意が必要なもの：

- `window.zoomLevel` … ディスプレイごとに最適値が異なる
- `projectManager.git.baseFolders` … WSL 専用パス (`/home/<user>/private`)
- `security.allowedUNCHosts` … WSL 専用 (`wsl.localhost`)

> settings.json は repo へ symlink されるため、VSCode UI 上での設定変更はそのまま
> repo ファイルに反映される（= コミットすれば他デバイスに共有される）。
