# PowerShell 学習リポジトリ

PowerShellの基礎から学ぶための学習用リポジトリです。

## 環境

- PowerShell 7.x (PowerShell Core)
- Linux/Ubuntu環境で動作確認

## 目次

1. [基本構文](01-basics.md) - 変数、データ型、演算子、制御構造
2. [関数とスクリプト](02-functions.md) - 関数の定義、パラメータ、スコープ
3. [オブジェクト操作](03-objects.md) - パイプライン、プロパティ、メソッド
4. [ファイル操作](04-files.md) - ファイル・ディレクトリの操作
5. [高度なトピック](05-advanced.md) - エラーハンドリング、モジュール、など

## 学習の進め方

1. 各章のMarkdownファイル（01-basics.mdなど）を読む
2. [examples/](examples/) のサンプルコードを実行して動作を確認
3. [exercises/](exercises/) の練習問題に挑戦
4. わからない場合は `exercises/solutions/` の解答例を参照

## サンプルスクリプト

[examples/](examples/) ディレクトリに実行可能なサンプルスクリプトがあります。

```bash
# 実行方法
pwsh examples/01-hello.ps1
pwsh examples/02-variables.ps1
```

## 練習問題

[exercises/](exercises/) ディレクトリに練習問題があります。レベル別にファイルが分かれているので、1つずつ解いて実行できます。

**難易度レベル:**
- ★ レベル1: 穴埋め問題（基本構文を覚える）
- ★★ レベル2: エラー修正（よくあるミスから学ぶ）
- ★★★ レベル3: 指示から実装（自分で考えて書く）
- ★★★★ レベル4: 応用問題（複数の概念を組み合わせる）

```bash
# レベル1から順番に挑戦
code exercises/01-level1-fill.ps1
code exercises/02-level2-fix.ps1
code exercises/03-level3-implement.ps1
code exercises/04-level4-advanced.ps1

# 解答例を確認
pwsh exercises/solutions/01-level1-fill.ps1
pwsh exercises/solutions/02-level2-fix.ps1
```

## PowerShellの起動

```bash
pwsh
```

終了する場合は `exit` または `Ctrl+D`
