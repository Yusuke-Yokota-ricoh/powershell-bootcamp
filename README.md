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

| 章 | タイトル | 内容 | 状態 |
|---|---------|------|------|
| 1 | [基本構文](01-basics.md) | 変数、データ型、演算子、制御構造 | ✅ 完成 |
| 2 | [関数とスクリプト](02-functions.md) | 関数の定義、パラメータ、スコープ | ✅ 完成 |
| 3 | [オブジェクト操作](03-objects.md) | パイプライン、フィルタリング、ソート | ✅ 完成 |
| 4 | [ファイル操作](04-files.md) | ファイル読み書き、検索、バックアップ | ✅ 完成 |
| 5 | [高度なトピック](05-advanced.md) | エラーハンドリング、モジュール | 🚧 準備中 |

## 学習の進め方

1. 各章のMarkdownファイル（01-basics.mdなど）を読む
2. [examples/](examples/) のサンプルコードを実行して動作を確認
3. [exercises/](exercises/) の練習問題に挑戦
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
│
├── examples/                    # サンプルコード（実行可能）
│   ├── 01-hello.ps1            # Hello World
│   ├── 02-variables.ps1        # 変数とデータ型
│   ├── 03-loops.ps1            # ループ
│   ├── 04-conditionals.ps1     # 条件分岐
│   ├── 05-functions.ps1        # 関数の例
│   ├── 06-objects.ps1          # オブジェクト操作の例
│   └── 07-files.ps1            # ファイル操作の例
│
└── exercises/                    # 練習問題
    ├── ch01-basics-level1.ps1    # 第1章 基本構文: レベル1
    ├── ch01-basics-level2.ps1    # 第1章 基本構文: レベル2
    ├── ch01-basics-level3.ps1    # 第1章 基本構文: レベル3
    ├── ch01-basics-level4.ps1    # 第1章 基本構文: レベル4
    ├── ch02-functions-level1.ps1 # 第2章 関数: レベル1
    ├── ch02-functions-level2.ps1 # 第2章 関数: レベル2
    ├── ch02-functions-level3.ps1 # 第2章 関数: レベル3
    ├── ch02-functions-level4.ps1 # 第2章 関数: レベル4
    ├── ch03-objects-level1.ps1   # 第3章 オブジェクト: レベル1
    ├── ch03-objects-level2.ps1   # 第3章 オブジェクト: レベル2
    ├── ch03-objects-level3.ps1   # 第3章 オブジェクト: レベル3
    ├── ch03-objects-level4.ps1   # 第3章 オブジェクト: レベル4
    ├── ch04-files-level1.ps1     # 第4章 ファイル: レベル1
    ├── ch04-files-level2.ps1     # 第4章 ファイル: レベル2
    ├── ch04-files-level3.ps1     # 第4章 ファイル: レベル3
    ├── ch04-files-level4.ps1     # 第4章 ファイル: レベル4
    └── solutions/                # 解答例
        └── (同じファイル名)
```
