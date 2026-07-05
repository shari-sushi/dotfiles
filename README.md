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
| `vscode-keybindings.json` | 同ディレクトリの `keybindings.json`（Windows互換キーバインド） |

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

## キーボードショートカット (vscode-keybindings.json)

Windows での操作感に合わせたキーバインド（元々 Windows 中心／私物 PC が Windows のため）。
`keybindings.json` として全デバイス共通で symlink 共有している。

| 操作 | このリポジトリのキー | Windows 標準 |
| --- | --- | --- |
| **戻る / 進む**（定義ジャンプ後など） | `Option+←/→` | `Alt+←/→` |
| 単語単位の移動 | `Ctrl+←/→` | `Ctrl+←/→` |
| 単語単位の選択 | `Ctrl+Shift+←/→` | `Ctrl+Shift+←/→` |
| 単語単位の削除 | `Ctrl+Backspace` / `Ctrl+Delete` | 同左 |
| 行頭・行末（Home/End 相当） | `Cmd+←/→`（mac 標準のまま） | `Home` / `End` |
| 文書先頭・末尾（Ctrl+Home/End 相当） | `Cmd+↑/↓`（mac 標準のまま） | `Ctrl+Home` / `Ctrl+End` |

> `Option+←/→` は mac 標準では単語移動だが、Windows に合わせて「戻る/進む」に再割当て
> している。その代わり単語移動を `Ctrl+←/→`（Windows と同じ）へ移した。

### ⚠️ mac のみ必要な手動設定

単語移動の `Ctrl+←/→` は、そのままでは macOS の「操作スペース切替」に奪われ VSCode に届かない。
以下で無効化する：

> システム設定 → キーボード → キーボードショートカット → **Mission Control**
> → 「操作スペースを1つ左/右に移動」(`⌃←` / `⌃→`) のチェックを外す

（Windows / WSL ではこの設定は不要。）
