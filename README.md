# PowerShell 学習リポジトリ

PowerShellの基礎から学ぶための学習用リポジトリです。

## 環境

- **PowerShell 7.x (PowerShell Core)**
- **クロスプラットフォーム対応**
  - ✅ Windows
  - ✅ Linux (Ubuntu, Debian, RHEL, etc.)
  - ✅ macOS
- 本リポジトリはLinux/Ubuntu環境で動作確認済み

### PowerShellのインストール

**Linux (Ubuntu/Debian):**
```bash
# スクリプトを使ってインストール
./install_powershell.sh
```

**macOS:**
```bash
brew install --cask powershell
```

**Windows:**
- Microsoft Storeから「PowerShell」をインストール
- または [公式サイト](https://learn.microsoft.com/powershell/scripting/install/installing-powershell) からダウンロード

## 目次

各章は独立して学習できますが、順番に進めることをおすすめします。

| 章 | タイトル | 学ぶ内容 | 状態 |
|---|---------|---------|------|
| 1 | [基本構文](01-basics.md) | 変数、データ型、演算子、制御構造（if/for/while） | ✅ 完成 |
| 2 | [関数とスクリプト](02-functions.md) | 関数定義、パラメータ、戻り値、スコープ、スクリプトファイル | ✅ 完成 |
| 3 | [オブジェクト操作](03-objects.md) | パイプライン、Where-Object、Select-Object、Sort-Object | ✅ 完成 |
| 4 | [ファイル操作](04-files.md) | ファイル読み書き、ディレクトリ操作、テキスト検索 | ✅ 完成 |
| 5 | [高度なトピック](05-advanced.md) | Try-Catch、正規表現、モジュール、パフォーマンス最適化 | ✅ 完成 |

## クイックスタート

```bash
# 1. PowerShellの起動
pwsh

# 2. 最初のコマンドを試す
Write-Host "Hello, PowerShell!"

# 3. サンプルコードを実行
pwsh examples/01-hello.ps1

# 4. 練習問題に挑戦
pwsh exercises/ch01-basics-level1.ps1

# 5. 解答例を確認
pwsh exercises/solutions/ch01-basics-level1.ps1
```

## 学習の進め方

1. 各章のMarkdownファイル（01-basics.mdなど）を読む
2. [examples/](examples/) のサンプルコードを実行して動作を確認
3. [exercises/](exercises/) の練習問題に挑戦（レベル1から順番に）
4. わからない場合は `exercises/solutions/` の解答例を参照

## サンプルスクリプト

[examples/](examples/) ディレクトリに実行可能なサンプルスクリプトがあります。

### 基本構文（01-basics.md対応）
```bash
pwsh examples/01-hello.ps1        # Hello World
pwsh examples/02-variables.ps1    # 変数とデータ型
pwsh examples/03-loops.ps1        # ループ
pwsh examples/04-conditionals.ps1 # 条件分岐
```

### 関数とスクリプト（02-functions.md対応）
```bash
pwsh examples/05-functions.ps1    # 関数の基本と応用例
```

### オブジェクト操作（03-objects.md対応）
```bash
pwsh examples/06-objects.ps1      # パイプライン、フィルタリング、ソート
```

### ファイル操作（04-files.md対応）
```bash
pwsh examples/07-files.ps1        # ファイル作成、読み書き、コピー
```

### 高度なトピック（05-advanced.md対応）
```bash
pwsh examples/08-advanced.ps1     # エラー処理、正規表現、パフォーマンス
```

## 練習問題

[exercises/](exercises/) ディレクトリに練習問題があります。レベル別にファイルが分かれているので、1つずつ解いて実行できます。

**難易度レベル:**
- ★ レベル1: 穴埋め問題（基本構文を覚える）
- ★★ レベル2: エラー修正（よくあるミスから学ぶ）
- ★★★ レベル3: 指示から実装（自分で考えて書く）
- ★★★★ レベル4: 応用問題（複数の概念を組み合わせる）

### 基本構文（01-basics.md対応）
```bash
# レベル1から順番に挑戦
code exercises/ch01-basics-level1.ps1   # ★ 穴埋め
code exercises/ch01-basics-level2.ps1   # ★★ エラー修正
code exercises/ch01-basics-level3.ps1   # ★★★ 実装
code exercises/ch01-basics-level4.ps1   # ★★★★ 応用

# 解答例を確認
pwsh exercises/solutions/ch01-basics-level1.ps1
```

### 関数とスクリプト（02-functions.md対応）
```bash
# レベル1から順番に挑戦
code exercises/ch02-functions-level1.ps1  # ★ 穴埋め
code exercises/ch02-functions-level2.ps1  # ★★ エラー修正
code exercises/ch02-functions-level3.ps1  # ★★★ 実装
code exercises/ch02-functions-level4.ps1  # ★★★★ 応用

# 解答例を確認
pwsh exercises/solutions/ch02-functions-level1.ps1
```

### オブジェクト操作（03-objects.md対応）
```bash
# レベル1から順番に挑戦
code exercises/ch03-objects-level1.ps1   # ★ 穴埋め
code exercises/ch03-objects-level2.ps1   # ★★ エラー修正
code exercises/ch03-objects-level3.ps1   # ★★★ 実装
code exercises/ch03-objects-level4.ps1   # ★★★★ 応用

# 解答例を確認
pwsh exercises/solutions/ch03-objects-level1.ps1
```

### ファイル操作（04-files.md対応）
```bash
# レベル1から順番に挑戦
code exercises/ch04-files-level1.ps1     # ★ 穴埋め
code exercises/ch04-files-level2.ps1     # ★★ エラー修正
code exercises/ch04-files-level3.ps1     # ★★★ 実装
code exercises/ch04-files-level4.ps1     # ★★★★ 応用

# 解答例を確認
pwsh exercises/solutions/ch04-files-level1.ps1
```

### 高度なトピック（05-advanced.md対応）
```bash
# レベル1から順番に挑戦
code exercises/ch05-advanced-level1.ps1  # ★ 穴埋め
code exercises/ch05-advanced-level2.ps1  # ★★ エラー修正
code exercises/ch05-advanced-level3.ps1  # ★★★ 実装
code exercises/ch05-advanced-level4.ps1  # ★★★★ 応用

# 解答例を確認
pwsh exercises/solutions/ch05-advanced-level1.ps1
```

### 実行方法のヒント

**方法1: pwshコマンドで実行（すべてのOS）**
```bash
pwsh exercises/ch01-basics-level1.ps1
```

**方法2: 直接実行（Linux/macOS）**
```bash
# すべてのファイルは実行権限付き
./exercises/ch01-basics-level1.ps1
```

## PowerShellの起動

```bash
pwsh
```

終了する場合は `exit` または `Ctrl+D`

## クロスプラットフォーム開発のポイント

本教材のすべてのコードは、Windows/Linux/macOSで動作するように設計されています。

**使用している機能:**
- ✅ 基本的なコマンドレット（`Write-Host`, `Get-ChildItem`, など）
- ✅ クロスプラットフォーム対応の構文
- ✅ PowerShell 7の標準機能

**避けているもの:**
- ❌ Windows専用コマンドレット（`Get-WmiObject`, `Win32_*`）
- ❌ プラットフォーム固有のパス（`C:\`, `\` など）
- ❌ レジストリ操作など、OS依存の機能

**将来の章で学ぶクロスプラットフォーム対応:**
- パスの扱い: `Join-Path`, `Split-Path`
- プラットフォーム判定: `$IsWindows`, `$IsLinux`, `$IsMacOS`

## よくある質問（FAQ）

<details>
<summary><strong>Q: PowerShellとPowerShell Coreの違いは？</strong></summary>

- **PowerShell 5.1以前**: Windows専用（Windows PowerShell）
- **PowerShell 7.x（PowerShell Core）**: クロスプラットフォーム対応

本教材はPowerShell 7.x（PowerShell Core）を対象としています。
</details>

<details>
<summary><strong>Q: スクリプトが実行できません（実行ポリシーエラー）</strong></summary>

Windowsの場合、実行ポリシーを変更する必要があります：

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

Linux/macOSでは、実行権限を付与してください：

```bash
chmod +x script.ps1
```
</details>

<details>
<summary><strong>Q: 各章にどのくらい時間がかかりますか？</strong></summary>

- 第1章（基本構文）: 約30分
- 第2章（関数）: 約40分
- 第3章（オブジェクト）: 約50分
- 第4章（ファイル操作）: 約60分
- 第5章（高度なトピック）: 約70分

**合計: 約4時間** で基礎から応用まで学べます。
</details>

<details>
<summary><strong>Q: 練習問題は必須ですか？</strong></summary>

必須ではありませんが、**強く推奨**します。各章に4つのレベルがあり、レベル1から順番に進めることで、確実に理解を深められます。
</details>

## ファイル構成

```
PowerShell/
├── README.md                    # このファイル
├── install_powershell.sh        # Linuxインストールスクリプト
│
├── 01-basics.md                 # 第1章: 基本構文
├── 02-functions.md              # 第2章: 関数とスクリプト
├── 03-objects.md                # 第3章: オブジェクト操作
├── 04-files.md                  # 第4章: ファイル操作
├── 05-advanced.md               # 第5章: 高度なトピック
│
├── CHEATSHEET.md                # クイックリファレンス（印刷推奨）
├── WORKSHOP.md                  # ワークショップ進行ガイド（講師用）
├── PROGRESS.md                  # 学習進捗チェックリスト
├── COMMON-ERRORS.md             # よくあるエラーと解決方法
├── validate.ps1                 # 自動テスト・採点ツール
│
├── examples/                    # サンプルコード（実行可能）
│   ├── 01-hello.ps1            # Hello World
│   ├── 02-variables.ps1        # 変数とデータ型
│   ├── 03-loops.ps1            # ループ
│   ├── 04-conditionals.ps1     # 条件分岐
│   ├── 05-functions.ps1        # 関数の例
│   ├── 06-objects.ps1          # オブジェクト操作の例
│   ├── 07-files.ps1            # ファイル操作の例
│   └── 08-advanced.ps1         # 高度なトピックの例
│
├── exercises/                   # 練習問題
│   ├── ch01-basics-level1.ps1   # 第1章: レベル1
│   ├── ch01-basics-level2.ps1   # 第1章: レベル2
│   ├── ch01-basics-level3.ps1   # 第1章: レベル3
│   ├── ch01-basics-level4.ps1   # 第1章: レベル4
│   ├── ch02-functions-level1.ps1  # 第2章: レベル1
│   ├── ... (同様に ch02〜ch05)
│   ├── final-project.ps1        # 統合演習プロジェクト
│   └── solutions/               # 解答例（全20ファイル）
│
└── templates/                   # ライブコーディング用テンプレート
    ├── README.md                # テンプレートの使い方
    ├── live-coding-01-basics.ps1     # 第1章用
    └── live-coding-03-pipeline.ps1   # 第3章用
```

## トラブルシューティング

### コマンドが見つからない

```bash
# PowerShellがインストールされているか確認
pwsh --version

# インストールされていない場合
./install_powershell.sh  # Linux
brew install --cask powershell  # macOS
```

### スクリプトが実行できない

```bash
# 実行権限を確認
ls -l script.ps1

# 実行権限を付与
chmod +x script.ps1

# または pwsh コマンドで実行
pwsh script.ps1
```

### 文字化けが発生する

```powershell
# UTF-8に設定
$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
```

## 🎓 ハンズオン・ワークショップ用資料

このリポジトリはハンズオン形式の学習に最適化されています。

### 講師向け資料
- **[WORKSHOP.md](WORKSHOP.md)** - ワークショップ進行ガイド（タイムテーブル、教え方のコツ）
- **[templates/](templates/)** - ライブコーディング用テンプレート
  - [live-coding-01-basics.ps1](templates/live-coding-01-basics.ps1) - 基本構文
  - [live-coding-03-pipeline.ps1](templates/live-coding-03-pipeline.ps1) - パイプライン

### 学習者向け資料
- **[CHEATSHEET.md](CHEATSHEET.md)** - 1ページクイックリファレンス（印刷推奨）
- **[PROGRESS.md](PROGRESS.md)** - 学習進捗チェックリスト
- **[COMMON-ERRORS.md](COMMON-ERRORS.md)** - よくあるエラーと解決方法

### ツール
- **[validate.ps1](validate.ps1)** - 練習問題の自動テスト・採点ツール
  ```bash
  # すべてテスト
  pwsh validate.ps1 -All

  # 特定の問題をテスト
  pwsh validate.ps1 -Chapter 1 -Level 1
  ```

### 統合演習
- **[exercises/final-project.ps1](exercises/final-project.ps1)** - 全章の知識を使う実践プロジェクト
  - プロジェクト1: ログ分析ツール
  - プロジェクト2: バックアップシステム
  - プロジェクト3: システム監視ツール
  - プロジェクト4: CSVデータ処理ツール
  - プロジェクト5: 自由課題

## 参考リンク

- [PowerShell 公式ドキュメント](https://learn.microsoft.com/powershell/)
- [PowerShell GitHub](https://github.com/PowerShell/PowerShell)
- [PowerShell Gallery](https://www.powershellgallery.com/)

## ライセンス

このプロジェクトは学習目的で作成されています。自由に使用・改変してください。
