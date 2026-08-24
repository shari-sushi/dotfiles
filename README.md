# dotfiles

VSCode / シェル環境のデバイス間共通化用 dotfiles。

## セットアップ

```bash
./install.sh
```

`install.sh` が以下を symlink します（既存ファイルは上書き）。

| リンク元 (repo) | リンク先 |
| --- | --- |
| `.zshrc` / `.zshrc.mac` / `.zshrc.linux` / `.zshrc.peco` | `~/.zshrc` ほか |
| `.gitconfig` | `~/.gitconfig` |
| `vscode-settings.json` | OS別: mac=`~/Library/Application Support/Code/User/settings.json` / Linux・WSL=`~/.config/Code/User/settings.json` |
| `vscode-keybindings.json` | 同ディレクトリの `keybindings.json`（Windows互換キーバインド） |

VSCode 拡張機能はインストール時に対話で導入可（`vscode-extensions.txt`）。

## 共通化の方針

### シェル (.zshrc)

共通の `.zshrc` が OS を判定して `.zshrc.mac` / `.zshrc.linux` を `source` する分割方式。
端末固有の設定は gitignore 対象の `~/.zshrc.local` に書く。

### peco (.zshrc.peco)

インクリメンタル検索ツール `peco` を使ったキーバインドを `.zshrc.peco` にまとめている。
`.zshrc` の末尾から `source` しており、`peco` が入っていない環境では読み込んでも何もしない。

| キー | 動作 |
| --- | --- |
| `Ctrl+R` | コマンド履歴を絞り込み、選んだものを入力欄に展開する（実行はしないので編集できる） |
| `Ctrl+G` | git ブランチを最終コミット順に並べて絞り込み、選んだブランチへ `git switch` する |

`peco` 本体は `install.sh` が Homebrew 経由で入れる。Homebrew の無い環境では
[peco の Installation](https://github.com/peco/peco#installation) を参照して各自で入れる。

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

**対象 mac は JIS 配列キーボード。**

### 設計方針

矢印との組み合わせに使えるモディファイアは Cmd / Option / Ctrl の3つ。Mac の主役キーである
**Cmd（＝Windows の Ctrl に相当する指の感覚）に「単語移動」** を割り当てるのが基本方針。
`Ctrl+←/→` は使わないため、後述の Mission Control 無効化は **不要**。

| 操作 | このリポジトリのキー | 備考 / Windows 標準 |
| --- | --- | --- |
| 単語単位の移動 | `Cmd+←/→` | Win の `Ctrl+←/→` に相当 |
| 単語単位の選択 | `Cmd+Shift+←/→` | |
| 単語単位の削除 | `Cmd+Backspace` / `Cmd+Delete` | Win の `Ctrl+Backspace/Delete` |
| 行頭・行末（Home/End 相当） | `Option+←/→` | Win の `Home` / `End` |
| 行頭・行末まで選択 | `Option+Shift+←/→` | Win の `Shift+Home/End` |
| **戻る / 進む**（定義ジャンプ後など） | `Ctrl+-` / `Ctrl+Shift+-` | mac 標準のまま。Win は `Alt+←/→` |
| 文書先頭・末尾 | `Cmd+↑/↓` | mac 標準のまま。Win は `Ctrl+Home/End` |

> `Cmd+←/→` は mac 標準では行頭・行末だが、単語移動に再割当てした。その代わり行頭・行末を
> `Option+←/→` へ移動。`Ctrl` は矢印に割り当てず「戻る/進む」(`Ctrl+-`) に使う。

### ⚠️ Mission Control について（この方針では不要）

上記は `Ctrl+←/→` を使わないため、macOS 側の設定変更は不要。
（もし将来 `Ctrl+←/→` を単語移動などに使いたくなった場合は、macOS の「操作スペース切替」に
奪われるため以下の無効化が必要になる）

> システム設定 → キーボード → キーボードショートカット → **Mission Control**
> → 「操作スペースを1つ左/右に移動」(`⌃←` / `⌃→`) のチェックを外す

（Windows / WSL ではこの設定は不要。）
