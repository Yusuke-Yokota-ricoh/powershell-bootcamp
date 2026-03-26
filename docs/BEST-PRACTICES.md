# PowerShell ベストプラクティスガイド

PowerShellスクリプトを書く際の推奨スタイル、パターン、注意点をまとめたガイドです。

---

## 目次

1. [命名規則](#1-命名規則)
2. [コードスタイル](#2-コードスタイル)
3. [エラーハンドリング](#3-エラーハンドリング)
4. [パフォーマンス](#4-パフォーマンス)
5. [セキュリティ](#5-セキュリティ)
6. [クロスプラットフォーム対応](#6-クロスプラットフォーム対応)
7. [コメントとドキュメント](#7-コメントとドキュメント)
8. [テスト](#8-テスト)

---

## 1. 命名規則

### 1.1 関数名

**✓ 推奨：動詞-名詞形式（Verb-Noun）**

```powershell
# Good
Get-UserList
Set-Configuration
Remove-TempFiles
Test-NetworkConnection

# Bad
getUserList       # camelCase
setconfig         # 小文字のみ
delete_temp       # スネークケース
```

**承認された動詞を使用**

PowerShellには公式の動詞リストがあります：

```powershell
# よく使う動詞
Get     # 取得
Set     # 設定
New     # 新規作成
Remove  # 削除
Test    # テスト
Start   # 開始
Stop    # 停止
Add     # 追加
Clear   # クリア
Find    # 検索
```

リストを確認：
```powershell
Get-Verb
```

### 1.2 変数名

**✓ 推奨：PascalCase または camelCase**

```powershell
# Good
$UserName = "Alice"
$configFilePath = "/etc/config.json"
$TotalCount = 100

# Bad
$username          # すべて小文字
$CONFIG_FILE_PATH  # 大文字スネークケース
$total-count       # ハイフン
```

**意味のある名前を使う**

```powershell
# Good
$activeUsers = Get-User | Where-Object { $_.Status -eq "Active" }
$errorCount = $errors.Count

# Bad
$temp = Get-User | Where-Object { $_.Status -eq "Active" }
$x = $errors.Count
```

### 1.3 定数

**すべて大文字**

```powershell
$MAX_RETRY_COUNT = 3
$DEFAULT_TIMEOUT = 30
```

---

## 2. コードスタイル

### 2.1 インデント

**4スペースを使用**

```powershell
# Good
if ($condition) {
    Write-Host "Condition is true"
    foreach ($item in $items) {
        Process-Item $item
    }
}

# Bad（2スペース）
if ($condition) {
  Write-Host "Condition is true"
}
```

### 2.2 中括弧の位置

**開き括弧は同じ行、閉じ括弧は単独行**

```powershell
# Good
if ($condition) {
    # 処理
}

function Get-Data {
    # 処理
}

# Bad
if ($condition)
{
    # 処理
}
```

### 2.3 行の長さ

**1行は120文字以内を推奨**

```powershell
# Good：長い場合は改行
Get-ChildItem -Path $sourceDir -Filter "*.log" |
    Where-Object { $_.LastWriteTime -gt $threshold } |
    ForEach-Object { Process-LogFile $_ }

# Bad：長すぎる
Get-ChildItem -Path $sourceDir -Filter "*.log" | Where-Object { $_.LastWriteTime -gt $threshold } | ForEach-Object { Process-LogFile $_ }
```

### 2.4 パイプラインの改行

**パイプラインは各ステップで改行**

```powershell
# Good
Get-Process |
    Where-Object { $_.CPU -gt 100 } |
    Sort-Object CPU -Descending |
    Select-Object -First 10

# Acceptable（短い場合）
Get-Process | Where-Object { $_.CPU -gt 100 }
```

---

## 3. エラーハンドリング

### 3.1 Try-Catch-Finallyを使う

**すべての外部操作はエラーハンドリング**

```powershell
# Good
try {
    $content = Get-Content "config.json" -ErrorAction Stop
    $config = $content | ConvertFrom-Json
} catch [System.IO.FileNotFoundException] {
    Write-Host "Configuration file not found" -ForegroundColor Red
    exit 1
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Bad
$content = Get-Content "config.json"
$config = $content | ConvertFrom-Json  # エラーハンドリングなし
```

### 3.2 具体的な例外型をキャッチ

```powershell
# Good：具体的な例外を先にキャッチ
try {
    # 処理
} catch [System.IO.FileNotFoundException] {
    # ファイルが見つからない場合の処理
} catch [System.UnauthorizedAccessException] {
    # アクセス拒否の場合の処理
} catch {
    # その他のエラー
}

# Bad：すべて同じ処理
try {
    # 処理
} catch {
    Write-Host "Error occurred"
}
```

### 3.3 Finallyでクリーンアップ

```powershell
$stream = $null
try {
    $stream = [System.IO.File]::OpenRead("data.txt")
    # 処理
} catch {
    Write-Host "Error: $_"
} finally {
    if ($stream) {
        $stream.Close()
        $stream.Dispose()
    }
}
```

### 3.4 エラーメッセージは具体的に

```powershell
# Good
Write-Host "Failed to connect to server at $serverUrl (timeout: ${timeout}s)" -ForegroundColor Red

# Bad
Write-Host "Error" -ForegroundColor Red
```

---

## 4. パフォーマンス

### 4.1 foreach vs ForEach-Object

**大量データは foreach 文を使う**

```powershell
# Good：高速
$items = 1..10000
foreach ($item in $items) {
    $item * 2
}

# Bad：遅い（パイプラインのオーバーヘッド）
1..10000 | ForEach-Object { $_ * 2 }
```

ただし、パイプラインが便利な場合もある：

```powershell
# パイプラインが適切な場合
Get-Process |
    Where-Object { $_.CPU -gt 100 } |
    Sort-Object CPU -Descending
```

### 4.2 不要なパイプラインを避ける

```powershell
# Good
$users = Get-User
Write-Host "Total users: $($users.Count)"

# Bad
$count = Get-User | Measure-Object | Select-Object -ExpandProperty Count
```

### 4.3 文字列連結

```powershell
# Good：配列結合
$lines = @()
$lines += "Line 1"
$lines += "Line 2"
$result = $lines -join "`n"

# Better：StringBuilder（大量の場合）
$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("Line 1")
[void]$sb.AppendLine("Line 2")
$result = $sb.ToString()

# Bad：ループ内で連結（遅い）
$result = ""
foreach ($line in $lines) {
    $result += $line + "`n"
}
```

### 4.4 実行時間の計測

```powershell
$elapsed = Measure-Command {
    # 処理
}
Write-Host "Elapsed: $($elapsed.TotalSeconds) seconds"
```

---

## 5. セキュリティ

### 5.1 パスワードや機密情報をハードコードしない

```powershell
# Bad
$password = "P@ssw0rd123"
$apiKey = "sk-1234567890abcdef"

# Good：環境変数
$password = $env:DB_PASSWORD
$apiKey = $env:API_KEY

# Good：SecureString（パスワード）
$securePassword = Read-Host "Enter password" -AsSecureString
```

### 5.2 SQLインジェクション対策

```powershell
# Bad：文字列連結
$query = "SELECT * FROM Users WHERE Name = '$userName'"

# Good：パラメータ化クエリ（使用するDB APIによる）
$command = $connection.CreateCommand()
$command.CommandText = "SELECT * FROM Users WHERE Name = @UserName"
$command.Parameters.AddWithValue("@UserName", $userName)
```

### 5.3 コマンドインジェクション対策

```powershell
# Bad：ユーザー入力を直接実行
$userInput = Read-Host "Enter command"
Invoke-Expression $userInput  # 危険！

# Good：検証してから実行
$allowedCommands = @("Get-Process", "Get-Service")
if ($allowedCommands -contains $userInput) {
    & $userInput
} else {
    Write-Host "Invalid command" -ForegroundColor Red
}
```

### 5.4 ファイルパスの検証

```powershell
# Good：パストラバーサル対策
function Test-SafePath {
    param([string]$Path)

    $fullPath = [System.IO.Path]::GetFullPath($Path)
    $basePath = [System.IO.Path]::GetFullPath($HOME)

    return $fullPath.StartsWith($basePath)
}

$userPath = Read-Host "Enter file path"
if (Test-SafePath $userPath) {
    Get-Content $userPath
} else {
    Write-Host "Invalid path" -ForegroundColor Red
}
```

---

## 6. クロスプラットフォーム対応

### 6.1 パス区切り文字

```powershell
# Bad：ハードコード
$path = "C:\Users\Alice\Documents"  # Windowsのみ

# Good：Join-Path を使う
$path = Join-Path $HOME "Documents"  # すべてのOS
```

### 6.2 環境変数

```powershell
# Good：クロスプラットフォーム
$home = $HOME
$tempDir = $env:TEMP ?? $env:TMPDIR ?? "/tmp"

# Bad：Windows専用
$appData = $env:APPDATA  # Linuxには存在しない
```

### 6.3 プラットフォーム判定

```powershell
if ($IsWindows) {
    # Windows固有の処理
} elseif ($IsLinux) {
    # Linux固有の処理
} elseif ($IsMacOS) {
    # macOS固有の処理
}
```

### 6.4 避けるべきコマンド

```powershell
# Bad：Windows専用
Get-WmiObject Win32_ComputerSystem
Get-EventLog

# Good：クロスプラットフォーム
Get-CimInstance  # WMIの代替（Windows）
Get-Process
Get-ChildItem
```

---

## 7. コメントとドキュメント

### 7.1 関数のドキュメント

**Comment-Based Helpを使う**

```powershell
function Get-UserData {
    <#
    .SYNOPSIS
    ユーザーデータを取得します。

    .DESCRIPTION
    指定されたユーザーIDに基づいて、ユーザーの詳細情報を取得します。

    .PARAMETER UserId
    取得するユーザーのID

    .EXAMPLE
    Get-UserData -UserId 123
    ユーザーID 123 のデータを取得

    .OUTPUTS
    PSCustomObject
    #>
    param(
        [Parameter(Mandatory=$true)]
        [int]$UserId
    )

    # 実装
}
```

ヘルプを表示：
```powershell
Get-Help Get-UserData -Full
```

### 7.2 コメントの書き方

```powershell
# Good：なぜそうするのかを説明
# ファイルロックを避けるため、読み取り専用でオープン
$stream = [System.IO.File]::OpenRead($path)

# Bad：何をしているか（コードを読めばわかる）
# ファイルを開く
$stream = [System.IO.File]::OpenRead($path)
```

### 7.3 TODOコメント

```powershell
# TODO: エラーハンドリングを追加
# FIXME: パフォーマンス問題を修正
# HACK: 一時的な回避策
```

---

## 8. テスト

### 8.1 関数は小さく、テスト可能に

```powershell
# Good：小さな関数
function Get-ActiveUsers {
    Get-User | Where-Object { $_.Status -eq "Active" }
}

function Get-UserCount {
    param([array]$Users)
    return $Users.Count
}

# 使用
$users = Get-ActiveUsers
$count = Get-UserCount $users
```

### 8.2 副作用を避ける

```powershell
# Good：Pure Function（副作用なし）
function Add-Numbers {
    param([int]$A, [int]$B)
    return $A + $B
}

# Bad：グローバル変数を変更
$global:total = 0
function Add-ToTotal {
    param([int]$Value)
    $global:total += $Value
}
```

### 8.3 テストツールを使う

Pester（PowerShellの標準テストフレームワーク）：

```powershell
# Install
Install-Module -Name Pester -Force

# テストファイル：MyFunction.Tests.ps1
Describe "Add-Numbers" {
    It "2 + 3 = 5" {
        Add-Numbers -A 2 -B 3 | Should -Be 5
    }

    It "負の数も処理できる" {
        Add-Numbers -A -5 -B 3 | Should -Be -2
    }
}

# 実行
Invoke-Pester
```

---

## まとめ：チェックリスト

スクリプトを書いたら、以下を確認：

- [ ] 関数名は動詞-名詞形式？
- [ ] 変数名は意味がわかる？
- [ ] インデントは4スペース？
- [ ] エラーハンドリングは十分？
- [ ] パフォーマンスを考慮している？
- [ ] パスワードなどハードコードしていない？
- [ ] クロスプラットフォーム対応（Join-Path, $HOME使用）？
- [ ] コメントは「なぜ」を説明している？
- [ ] 関数は小さく、テスト可能？

---

## さらに学ぶ

- **[RECIPES.md](RECIPES.md)** - 実践的なレシピ集
- **[COMMON-ERRORS.md](COMMON-ERRORS.md)** - よくあるエラーと対処法
- **[05-advanced.md](../05-advanced.md)** - エラーハンドリング、デバッグ

---

**良いコードを書いて、保守性の高いスクリプトを作りましょう！**
