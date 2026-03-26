# コントリビューションガイド

PowerShell学習リポジトリへの貢献を歓迎します！このガイドでは、貢献方法について説明します。

---

## 目次

1. [貢献の方法](#貢献の方法)
2. [開発環境のセットアップ](#開発環境のセットアップ)
3. [コーディング規約](#コーディング規約)
4. [テストの実行](#テストの実行)
5. [Pull Requestの作成](#pull-requestの作成)
6. [新しい章・問題の追加](#新しい章問題の追加)
7. [クイズの追加・修正](#クイズの追加修正)
8. [よくある質問](#よくある質問)

---

## 貢献の方法

以下のような貢献を歓迎します：

### コンテンツの追加・改善
- 新しい章や練習問題の追加
- 既存の教材の改善・修正
- サンプルコードの追加
- クイズ問題の追加

### ドキュメント
- 誤字脱字の修正
- 説明の改善
- 新しいガイドの追加
- 翻訳（英語など）

### ツール・スクリプト
- 新しいツールの作成
- 既存ツールの改善
- バグ修正

### バグ報告
- 誤った情報の報告
- スクリプトのエラー報告
- 動作しない例の報告

---

## 開発環境のセットアップ

### 1. リポジトリのフォーク

GitHubで「Fork」ボタンをクリックして、自分のアカウントにコピーします。

### 2. ローカルにクローン

```bash
# HTTPSの場合
git clone https://github.com/YOUR_USERNAME/PowerShell.git

# SSHの場合
git clone git@github.com:YOUR_USERNAME/PowerShell.git

cd PowerShell
```

### 3. PowerShellのインストール

**Linux (Ubuntu/Debian):**
```bash
./install_powershell.sh
```

**macOS:**
```bash
brew install --cask powershell
```

**Windows:**
Microsoft Storeから「PowerShell」をインストール

### 4. 動作確認

```bash
# PowerShellのバージョン確認
pwsh --version

# サンプルコードを実行
pwsh examples/01-hello.ps1

# テストを実行
pwsh tools/validate.ps1 -All
```

---

## コーディング規約

**必ず [docs/BEST-PRACTICES.md](docs/BEST-PRACTICES.md) を参照してください。**

### 主要なルール

#### 1. 命名規則
- **関数名**: 動詞-名詞形式（例: `Get-UserList`, `Set-Config`）
- **変数名**: PascalCase または camelCase（例: `$UserName`, `$configPath`）

#### 2. インデント
- 4スペースを使用（タブは使用しない）

#### 3. クロスプラットフォーム対応
- パスは `Join-Path` を使用
- `$HOME` を使用（`C:\Users\...` などハードコードしない）
- `$IsWindows`, `$IsLinux`, `$IsMacOS` でプラットフォーム判定

#### 4. エラーハンドリング
- 外部操作には必ず `try-catch` を使用

```powershell
try {
    $content = Get-Content "file.txt" -ErrorAction Stop
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}
```

#### 5. コメント
- 「なぜ」を説明（「何を」ではない）
- 関数には Comment-Based Help を追加

```powershell
function Get-UserData {
    <#
    .SYNOPSIS
    ユーザーデータを取得します。

    .PARAMETER UserId
    取得するユーザーのID

    .EXAMPLE
    Get-UserData -UserId 123
    #>
    param([int]$UserId)
    # 実装
}
```

---

## テストの実行

### すべての練習問題をテスト

```bash
pwsh tools/validate.ps1 -All
```

### 特定の章をテスト

```bash
# 第1章をテスト
pwsh tools/validate.ps1 -Chapter 1

# 第1章のレベル1をテスト
pwsh tools/validate.ps1 -Chapter 1 -Level 1
```

### 手動テスト

```bash
# サンプルコードを実行
pwsh examples/01-hello.ps1

# 練習問題の解答を実行
pwsh exercises/solutions/ch01-basics-level1.ps1

# クイズを実行
pwsh tools/quiz.ps1 -Chapter 1
```

### テストが失敗した場合

1. エラーメッセージを確認
2. 該当ファイルを修正
3. 再度テストを実行
4. すべてのテストがパスするまで繰り返す

---

## Pull Requestの作成

### 1. ブランチを作成

```bash
# feature/ または fix/ で始める
git checkout -b feature/add-chapter6
git checkout -b fix/typo-in-basics
```

### 2. 変更をコミット

```bash
# 変更したファイルをステージング
git add .

# わかりやすいコミットメッセージ
git commit -m "Add Chapter 6: Networking basics"
git commit -m "Fix typo in 01-basics.md line 42"
```

**コミットメッセージの書き方:**
- 日本語または英語
- 何を変更したか明確に
- 1行目は簡潔に（50文字以内）

### 3. プッシュ

```bash
git push origin feature/add-chapter6
```

### 4. Pull Requestを作成

1. GitHubで自分のフォークを開く
2. 「Compare & pull request」ボタンをクリック
3. タイトルと説明を記入
4. 「Create pull request」をクリック

**PRの説明に含めること:**
- 何を変更したか
- なぜ変更したか
- テスト結果（`pwsh tools/validate.ps1 -All` の結果）
- スクリーンショット（UIの変更がある場合）

### 5. レビュー対応

- レビュアーのコメントに返信
- 必要に応じて修正
- 修正後は再度プッシュ

---

## 新しい章・問題の追加

### 新しい章を追加する場合

1. **Markdownファイルを作成**
   - ファイル名: `0X-topic.md`（例: `06-networking.md`）
   - 構成は既存の章を参考に

2. **サンプルコードを作成**
   - `examples/0X-topic.ps1`
   - 実行可能で動作確認済みのコード

3. **練習問題を作成**
   - `exercises/ch0X-topic-level1.ps1` ～ `level4.ps1`
   - 解答: `exercises/solutions/ch0X-topic-level1.ps1` ～ `level4.ps1`

4. **クイズを作成**
   - `quizzes/chapter6.json`
   - 10問（選択式、正誤、穴埋め）

5. **READMEを更新**
   - 目次に新しい章を追加
   - サンプルコードと練習問題のリンクを追加

### 既存の問題を改善する場合

1. 該当ファイルを編集
2. 解答例も忘れずに修正
3. テストを実行して確認

---

## クイズの追加・修正

### クイズデータの形式

`quizzes/chapterX.json`:

```json
{
  "title": "章のタイトル",
  "chapter": 1,
  "questions": [
    {
      "type": "multiple_choice",
      "question": "質問文",
      "choices": ["選択肢A", "選択肢B", "選択肢C", "選択肢D"],
      "correct": 1,
      "explanation": "解説文"
    },
    {
      "type": "true_false",
      "question": "質問文",
      "correct": true,
      "explanation": "解説文"
    },
    {
      "type": "fill_blank",
      "question": "質問文（___の部分を埋める）",
      "correct": ["正解1", "正解2"],
      "explanation": "解説文"
    }
  ]
}
```

### クイズのガイドライン

- 各章10問
- 形式は3種類（選択式、正誤、穴埋め）をバランスよく
- 解説は具体例を含める
- 難易度は初心者向けから中級まで

### テスト方法

```bash
# クイズを実際に実行して確認
pwsh tools/quiz.ps1 -Chapter 1
```

---

## ファイル構成

新しいファイルを追加する場合、以下の構成に従ってください：

```
PowerShell/
├── README.md                    # メインREADME
├── 0X-topic.md                  # 章のMarkdown
│
├── docs/                        # ドキュメント
│   ├── GUIDES.md
│   ├── CHEATSHEET.md
│   ├── BEST-PRACTICES.md
│   ├── RECIPES.md
│   └── ...
│
├── examples/                    # サンプルコード
│   └── 0X-topic.ps1
│
├── exercises/                   # 練習問題
│   ├── ch0X-topic-level1.ps1
│   └── solutions/
│       └── ch0X-topic-level1.ps1
│
├── quizzes/                     # クイズデータ
│   └── chapterX.json
│
└── tools/                       # ツール
    ├── validate.ps1
    └── quiz.ps1
```

---

## よくある質問

### Q: どんな貢献が歓迎されますか？

A: すべての貢献を歓迎します！誤字脱字の修正から、新しい章の追加まで、どんな規模でも大丈夫です。

### Q: 初心者でも貢献できますか？

A: もちろんです！誤字の修正、説明の改善、わかりにくい箇所の指摘など、初心者の視点は非常に貴重です。

### Q: 英語で貢献しても良いですか？

A: はい！英語でのドキュメント追加や翻訳も歓迎します。

### Q: テストはどうやって実行しますか？

A: `pwsh tools/validate.ps1 -All` ですべてのテストを実行できます。

### Q: PRを出す前に何を確認すべきですか？

A: 以下を確認してください：
- [ ] すべてのスクリプトが動作する
- [ ] `pwsh tools/validate.ps1 -All` がパスする
- [ ] クロスプラットフォーム対応（Windows/Linux/macOS）
- [ ] [docs/BEST-PRACTICES.md](docs/BEST-PRACTICES.md) に従っている
- [ ] コミットメッセージがわかりやすい

### Q: 大きな変更を提案したい場合は？

A: まず Issue を作成して、アイデアを共有してください。議論してから実装を始めると効率的です。

---

## コミュニケーション

### Issue を作成

- バグ報告
- 機能提案
- 質問

### Discussion を利用

- アイデアの共有
- 質問
- フィードバック

### Pull Request でレビュー

- コードレビュー
- 改善提案

---

## ライセンス

このプロジェクトに貢献することで、あなたの貢献が同じライセンス（学習目的・自由使用）の下で公開されることに同意したものとみなします。

---

## 謝辞

このプロジェクトへの貢献に感謝します！あなたの貢献が、多くの人のPowerShell学習を助けます。

---

**質問がある場合は、Issue を作成してください！**
