# PowerShell ファイル操作

この章で学ぶ内容は、すべてクロスプラットフォーム（Windows/Linux/macOS）で動作します。

## この章で学ぶこと

- ✅ ファイル・ディレクトリの一覧取得（Get-ChildItem）
- ✅ パス操作（Join-Path、Split-Path）
- ✅ ファイルの作成・読み込み・書き込み
- ✅ ファイルのコピー・移動・削除
- ✅ テキスト検索（Select-String）
- ✅ クロスプラットフォーム対応

所要時間: 約60分

## 1. ファイルとディレクトリの一覧取得

### Get-ChildItem

`Get-ChildItem` (エイリアス: `ls`, `dir`) は、ファイルとディレクトリの一覧を取得します。

```powershell
# カレントディレクトリの一覧
Get-ChildItem

# 短縮形
ls

# 特定のディレクトリ
Get-ChildItem -Path /tmp

# 再帰的に取得（サブディレクトリも含む）
Get-ChildItem -Recurse

# ファイルだけ
Get-ChildItem -File

# ディレクトリだけ
Get-ChildItem -Directory
```

### フィルタリング

```powershell
# パターンマッチ（.ps1ファイルだけ）
Get-ChildItem -Filter "*.ps1"

# 複数パターン
Get-ChildItem -Include "*.ps1", "*.md"

# 除外
Get-ChildItem -Exclude "*.tmp"

# 隠しファイルも表示
Get-ChildItem -Force
```

### 実用例

```powershell
# .ps1ファイルを名前順にソート
Get-ChildItem -Filter "*.ps1" | Sort-Object -Property Name

# サイズが大きい順に上位5件
Get-ChildItem -File |
    Sort-Object -Property Length -Descending |
    Select-Object -First 5 -Property Name, Length

# 最近更新されたファイル
Get-ChildItem -File |
    Sort-Object -Property LastWriteTime -Descending |
    Select-Object -First 10
```

## 2. パスの操作

### Join-Path（クロスプラットフォーム対応）

パスを結合します。OSに応じて適切な区切り文字を使います。

```powershell
# パスの結合（自動的に / または \ を使う）
$path = Join-Path -Path "/tmp" -ChildPath "myfile.txt"
# Linux/Mac: /tmp/myfile.txt
# Windows: \tmp\myfile.txt

# 複数のパスを結合
$path = Join-Path "/tmp" "subdir" "file.txt"
# 出力: /tmp/subdir/file.txt
```

### Split-Path

パスを分解します。

```powershell
$fullPath = "/home/user/documents/file.txt"

# ディレクトリ部分を取得
Split-Path -Path $fullPath -Parent
# 出力: /home/user/documents

# ファイル名を取得
Split-Path -Path $fullPath -Leaf
# 出力: file.txt

# 拡張子を取得
[System.IO.Path]::GetExtension($fullPath)
# 出力: .txt
```

### 絶対パスと相対パス

```powershell
# 相対パスを絶対パスに変換
$absolutePath = Resolve-Path -Path "./file.txt"

# カレントディレクトリの取得
$currentDir = Get-Location
# または
$currentDir = pwd
```

## 3. 存在確認

### Test-Path

ファイルやディレクトリの存在を確認します。

```powershell
# ファイルが存在するか
if (Test-Path -Path "myfile.txt") {
    Write-Host "ファイルが存在します"
} else {
    Write-Host "ファイルが存在しません"
}

# ディレクトリが存在するか
Test-Path -Path "/tmp" -PathType Container

# ファイルが存在するか
Test-Path -Path "file.txt" -PathType Leaf
```

## 4. ファイルとディレクトリの作成

### New-Item

```powershell
# 空のファイルを作成
New-Item -Path "newfile.txt" -ItemType File

# 内容を指定してファイル作成
New-Item -Path "data.txt" -ItemType File -Value "Hello, World!"

# ディレクトリを作成
New-Item -Path "newdir" -ItemType Directory

# 親ディレクトリも含めて作成
New-Item -Path "parent/child/grandchild" -ItemType Directory -Force

# 複数のファイルを一度に作成
"file1.txt", "file2.txt", "file3.txt" | ForEach-Object {
    New-Item -Path $_ -ItemType File
}
```

## 5. ファイルの読み書き

### Get-Content（読み込み）

```powershell
# ファイル全体を読み込む
$content = Get-Content -Path "file.txt"

# 各行が配列の要素になる
Get-Content "file.txt" | ForEach-Object {
    Write-Host "行: $_"
}

# 最初の5行だけ
Get-Content "file.txt" -TotalCount 5

# 最後の5行だけ
Get-Content "file.txt" -Tail 5

# 生の文字列として読み込む（配列ではなく1つの文字列）
$content = Get-Content "file.txt" -Raw
```

### Set-Content（書き込み）

```powershell
# ファイルに書き込む（上書き）
Set-Content -Path "output.txt" -Value "Hello, PowerShell!"

# 複数行を書き込む
$lines = @("Line 1", "Line 2", "Line 3")
Set-Content -Path "output.txt" -Value $lines

# 配列を書き込む
1..10 | Set-Content -Path "numbers.txt"
```

### Add-Content（追記）

```powershell
# ファイルに追記
Add-Content -Path "log.txt" -Value "新しいログエントリ"

# 日時付きでログ追記
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content -Path "log.txt" -Value "$timestamp - イベント発生"
```

### Out-File

```powershell
# コマンドの出力をファイルに保存
Get-Process | Out-File -FilePath "processes.txt"

# 追記モード
Get-Date | Out-File -FilePath "dates.txt" -Append
```

## 6. ファイルのコピー・移動・削除

### Copy-Item（コピー）

```powershell
# ファイルをコピー
Copy-Item -Path "source.txt" -Destination "backup.txt"

# ディレクトリごとコピー（再帰的）
Copy-Item -Path "sourcedir" -Destination "backupdir" -Recurse

# 複数ファイルをコピー
Copy-Item -Path "*.txt" -Destination "/tmp/"

# 上書き確認なし
Copy-Item -Path "file.txt" -Destination "dest.txt" -Force
```

### Move-Item（移動・リネーム）

```powershell
# ファイルを移動
Move-Item -Path "file.txt" -Destination "/tmp/"

# ファイルをリネーム
Move-Item -Path "oldname.txt" -Destination "newname.txt"

# ディレクトリを移動
Move-Item -Path "olddir" -Destination "newdir"
```

### Remove-Item（削除）

```powershell
# ファイルを削除
Remove-Item -Path "file.txt"

# 確認なしで削除
Remove-Item -Path "file.txt" -Force

# ディレクトリを再帰的に削除
Remove-Item -Path "mydir" -Recurse

# パターンマッチで削除
Remove-Item -Path "*.tmp"

# 複数ファイルを削除
Get-ChildItem -Filter "*.log" | Remove-Item
```

**⚠️ 注意**: `Remove-Item -Recurse` は取り消せません。実行前に必ず確認してください。

## 7. テキスト検索

### Select-String

ファイル内のテキストを検索します（grepに相当）。

```powershell
# ファイルから文字列を検索
Select-String -Path "file.txt" -Pattern "error"

# 複数ファイルから検索
Select-String -Path "*.log" -Pattern "error"

# 大文字小文字を区別しない
Select-String -Path "file.txt" -Pattern "ERROR" -CaseSensitive

# 正規表現で検索
Select-String -Path "*.ps1" -Pattern "function\s+\w+"

# 行番号も表示（デフォルトで表示される）
Select-String -Path "file.txt" -Pattern "TODO"

# マッチした行だけ取得
Select-String -Path "file.txt" -Pattern "error" |
    ForEach-Object { $_.Line }
```

### 実用例

```powershell
# エラーログを検索
Get-ChildItem -Filter "*.log" |
    Select-String -Pattern "ERROR|FATAL" |
    Select-Object -Property Filename, LineNumber, Line

# TODOコメントを検索
Get-ChildItem -Filter "*.ps1" -Recurse |
    Select-String -Pattern "# TODO:"
```

## 8. ファイル情報の取得

### プロパティへのアクセス

```powershell
$file = Get-Item "myfile.txt"

# ファイル情報
$file.Name           # ファイル名
$file.FullName       # フルパス
$file.Length         # サイズ（バイト）
$file.Extension      # 拡張子
$file.Directory      # 親ディレクトリ
$file.CreationTime   # 作成日時
$file.LastWriteTime  # 最終更新日時
$file.LastAccessTime # 最終アクセス日時
```

### サイズの単位変換

```powershell
$file = Get-Item "largefile.dat"

# バイト表示
$file.Length

# KB表示
$file.Length / 1KB

# MB表示
$file.Length / 1MB

# GB表示
$file.Length / 1GB

# 整形して表示
"{0:N2} MB" -f ($file.Length / 1MB)
```

## 9. クロスプラットフォーム対応

### プラットフォーム判定

```powershell
# プラットフォームを判定
if ($IsWindows) {
    Write-Host "Windows環境です"
} elseif ($IsLinux) {
    Write-Host "Linux環境です"
} elseif ($IsMacOS) {
    Write-Host "macOS環境です"
}
```

### パス区切り文字

```powershell
# ❌ 悪い例（Windowsでしか動かない）
$path = "C:\Users\name\file.txt"

# ✅ 良い例（クロスプラットフォーム）
$path = Join-Path $HOME "Documents" "file.txt"

# パス区切り文字を取得
[System.IO.Path]::DirectorySeparatorChar
# Windows: \
# Linux/Mac: /
```

### ホームディレクトリ

```powershell
# ホームディレクトリを取得（どのOSでも動く）
$homeDir = $HOME
# Windows: C:\Users\username
# Linux: /home/username
# Mac: /Users/username

# ドキュメントディレクトリへのパス
$docsPath = Join-Path $HOME "Documents"
```

## 10. 実用的なファイル操作

### ログファイルの管理

```powershell
# ログファイルに追記する関数
function Write-Log {
    param([string]$Message)

    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logEntry = "$timestamp - $Message"

    $logFile = Join-Path $HOME "app.log"
    Add-Content -Path $logFile -Value $logEntry
}

# 使用例
Write-Log "アプリケーション起動"
Write-Log "処理完了"
```

### バックアップスクリプト

```powershell
# 重要なファイルをバックアップ
$sourceDir = Join-Path $HOME "Documents"
$backupDir = Join-Path $HOME "Backups"
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backupPath = Join-Path $backupDir "backup_$timestamp"

# バックアップディレクトリを作成
New-Item -Path $backupPath -ItemType Directory -Force

# ファイルをコピー
Get-ChildItem -Path $sourceDir -Filter "*.txt" |
    Copy-Item -Destination $backupPath

Write-Host "バックアップ完了: $backupPath"
```

### 古いファイルの削除

```powershell
# 30日以上古いログファイルを削除
$cutoffDate = (Get-Date).AddDays(-30)

Get-ChildItem -Path "/var/log" -Filter "*.log" |
    Where-Object { $_.LastWriteTime -lt $cutoffDate } |
    Remove-Item -Force

Write-Host "古いログファイルを削除しました"
```

### CSVファイルの処理

```powershell
# CSVファイルの読み込み
$data = Import-Csv -Path "data.csv"

# データの処理
$data | Where-Object { $_.Age -gt 25 } |
    Select-Object -Property Name, Age

# CSVファイルへの書き込み
$output = @(
    [PSCustomObject]@{ Name = "Taro"; Age = 25 }
    [PSCustomObject]@{ Name = "Hanako"; Age = 30 }
)
$output | Export-Csv -Path "output.csv" -NoTypeInformation
```

## 練習問題

この章で学んだ内容を練習しましょう。`exercises/` フォルダに4つのレベルの問題があります：

- **★ レベル1**: [ch04-files-level1.ps1](exercises/ch04-files-level1.ps1) - 穴埋め問題
- **★★ レベル2**: [ch04-files-level2.ps1](exercises/ch04-files-level2.ps1) - エラー修正
- **★★★ レベル3**: [ch04-files-level3.ps1](exercises/ch04-files-level3.ps1) - 実装問題
- **★★★★ レベル4**: [ch04-files-level4.ps1](exercises/ch04-files-level4.ps1) - 応用問題

```bash
# サンプルコードを実行
pwsh examples/07-files.ps1

# 練習問題を開く
code exercises/ch04-files-level1.ps1

# 解答例を確認
pwsh exercises/solutions/ch04-files-level1.ps1
```

### 簡単な確認問題

ファイルを開く前に、以下を自分で試してみましょう：

1. カレントディレクトリの.ps1ファイルを一覧表示してください
2. "test.txt"というファイルを作成してください
3. "test.txt"に"Hello, PowerShell!"と書き込んでください
4. "test.txt"の内容を読み込んで表示してください

## この章で学んだこと

✅ **ファイル一覧**: `Get-ChildItem`（エイリアス: `ls`）、`-Filter`、`-Recurse`
✅ **パス操作**: `Join-Path`（クロスプラットフォーム）、`Split-Path`
✅ **存在確認**: `Test-Path`
✅ **ファイル作成**: `New-Item -ItemType File/Directory`
✅ **読み込み**: `Get-Content`（全体または行単位）
✅ **書き込み**: `Set-Content`（上書き）、`Add-Content`（追記）
✅ **操作**: `Copy-Item`、`Move-Item`、`Remove-Item`
✅ **検索**: `Select-String`（grepに相当）

クロスプラットフォーム対応：
- ✅ `Join-Path` を使う（`/` や `\` を直接書かない）
- ✅ `$HOME` でホームディレクトリを取得
- ✅ `$IsWindows`、`$IsLinux`、`$IsMacOS` で判定

⚠️ 注意: `Remove-Item -Recurse` は取り消せません！

## 次のステップ

[高度なトピック](05-advanced.md)に進んでください。

エラーハンドリング、正規表現、モジュール、パフォーマンス最適化など、
実践的なスクリプト開発に必要な高度なテクニックを学びます！
