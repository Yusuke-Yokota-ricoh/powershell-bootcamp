# PowerShell 実践レシピ集

実務でよく使うPowerShellスクリプトのレシピ集です。コピー＆ペーストして、すぐに使えます。

---

## 目次

1. [ログファイル分析](#1-ログファイル分析)
2. [定期バックアップ](#2-定期バックアップ)
3. [CSV/TSVデータ処理](#3-csvtsvデータ処理)
4. [システムヘルスチェック](#4-システムヘルスチェック)
5. [ファイル整理・クリーンアップ](#5-ファイル整理クリーンアップ)
6. [プロセス監視](#6-プロセス監視)
7. [レポート生成](#7-レポート生成)
8. [API呼び出し](#8-api呼び出し)
9. [テキスト処理](#9-テキスト処理)
10. [日常タスク自動化](#10-日常タスク自動化)

---

## 1. ログファイル分析

### 1.1 エラーログの抽出

```powershell
# エラー行だけを抽出
Get-Content "app.log" | Where-Object { $_ -match "ERROR|FATAL" }

# エラー行をファイルに保存
Get-Content "app.log" |
    Where-Object { $_ -match "ERROR|FATAL" } |
    Set-Content "errors.log"
```

### 1.2 特定期間のログ抽出

```powershell
# 今日のログだけ抽出
$today = Get-Date -Format "yyyy-MM-dd"
Get-Content "app.log" | Where-Object { $_ -match $today }

# 過去7日間のエラー統計
$logs = Get-Content "app.log"
$errors = $logs | Where-Object { $_ -match "ERROR" }
Write-Host "Total errors: $($errors.Count)"
```

### 1.3 複数ログファイルの集約

```powershell
# すべての.logファイルからエラーを抽出
Get-ChildItem -Path "logs/" -Filter "*.log" | ForEach-Object {
    Write-Host "`n=== $($_.Name) ===" -ForegroundColor Cyan
    Get-Content $_.FullName | Where-Object { $_ -match "ERROR" }
}
```

### 1.4 エラー頻度の集計

```powershell
# エラーメッセージごとの出現回数
Get-Content "app.log" |
    Where-Object { $_ -match "ERROR" } |
    Group-Object |
    Sort-Object Count -Descending |
    Select-Object Count, Name -First 10
```

---

## 2. 定期バックアップ

### 2.1 ディレクトリのバックアップ

```powershell
# 日付付きバックアップ
$date = Get-Date -Format "yyyyMMdd_HHmmss"
$source = Join-Path $HOME "Documents/project"
$backup = Join-Path $HOME "Backups/project_$date"

Copy-Item -Path $source -Destination $backup -Recurse
Write-Host "Backup completed: $backup"
```

### 2.2 差分バックアップ（更新されたファイルのみ）

```powershell
$source = Join-Path $HOME "Documents/project"
$backup = Join-Path $HOME "Backups/project_latest"

# 新しいファイルだけコピー
Get-ChildItem -Path $source -Recurse | ForEach-Object {
    $dest = $_.FullName.Replace($source, $backup)

    if (-not (Test-Path $dest) -or $_.LastWriteTime -gt (Get-Item $dest).LastWriteTime) {
        $destDir = Split-Path $dest -Parent
        if (-not (Test-Path $destDir)) {
            New-Item -ItemType Directory -Path $destDir -Force | Out-Null
        }
        Copy-Item $_.FullName -Destination $dest
        Write-Host "Copied: $($_.Name)"
    }
}
```

### 2.3 古いバックアップの削除

```powershell
# 30日以上前のバックアップを削除
$backupDir = Join-Path $HOME "Backups"
$threshold = (Get-Date).AddDays(-30)

Get-ChildItem -Path $backupDir -Recurse |
    Where-Object { $_.LastWriteTime -lt $threshold } |
    ForEach-Object {
        Write-Host "Deleting old backup: $($_.Name)"
        Remove-Item $_.FullName -Recurse -Force
    }
```

---

## 3. CSV/TSVデータ処理

### 3.1 CSVファイルの読み込みとフィルタリング

```powershell
# CSVを読み込んで条件でフィルタ
$data = Import-Csv "users.csv"
$activeUsers = $data | Where-Object { $_.Status -eq "Active" }
$activeUsers | Export-Csv "active_users.csv" -NoTypeInformation
```

### 3.2 CSVの列を選択・並び替え

```powershell
# 特定の列だけ抽出してソート
Import-Csv "sales.csv" |
    Select-Object Date, Product, Amount |
    Sort-Object Amount -Descending |
    Export-Csv "top_sales.csv" -NoTypeInformation
```

### 3.3 複数CSVの結合

```powershell
# 複数のCSVを1つにまとめる
$allData = @()
Get-ChildItem -Filter "*.csv" | ForEach-Object {
    $allData += Import-Csv $_.FullName
}
$allData | Export-Csv "combined.csv" -NoTypeInformation
```

### 3.4 CSVの集計

```powershell
# カテゴリ別の合計
$data = Import-Csv "sales.csv"
$summary = $data |
    Group-Object Category |
    Select-Object Name, @{Name="Total"; Expression={($_.Group | Measure-Object Amount -Sum).Sum}}

$summary | Format-Table -AutoSize
```

---

## 4. システムヘルスチェック

### 4.1 ディスク使用率チェック

```powershell
# ディスク使用率を確認
Get-PSDrive -PSProvider FileSystem |
    Where-Object { $_.Used -gt 0 } |
    Select-Object Name,
        @{Name="Used(GB)"; Expression={[math]::Round($_.Used/1GB, 2)}},
        @{Name="Free(GB)"; Expression={[math]::Round($_.Free/1GB, 2)}},
        @{Name="Usage(%)"; Expression={[math]::Round(($_.Used/($_.Used+$_.Free))*100, 2)}} |
    Format-Table -AutoSize
```

### 4.2 プロセスのメモリ使用量チェック

```powershell
# メモリを多く使っているプロセスTOP 10
Get-Process |
    Sort-Object WorkingSet -Descending |
    Select-Object -First 10 Name,
        @{Name="Memory(MB)"; Expression={[math]::Round($_.WorkingSet/1MB, 2)}} |
    Format-Table -AutoSize
```

### 4.3 サービス状態チェック（Linux/macOS非対応）

```powershell
# Windowsのみ：重要なサービスの状態確認
if ($IsWindows) {
    $services = @("wuauserv", "Spooler", "W3SVC")
    Get-Service $services | Select-Object Name, Status | Format-Table -AutoSize
}
```

### 4.4 ネットワーク接続テスト

```powershell
# 複数ホストへの接続テスト
$hosts = @("google.com", "github.com", "example.com")
foreach ($host in $hosts) {
    $result = Test-Connection -ComputerName $host -Count 1 -Quiet
    if ($result) {
        Write-Host "✓ $host is reachable" -ForegroundColor Green
    } else {
        Write-Host "✗ $host is unreachable" -ForegroundColor Red
    }
}
```

---

## 5. ファイル整理・クリーンアップ

### 5.1 拡張子ごとにファイルを整理

```powershell
# ダウンロードフォルダを拡張子ごとに整理
$sourceDir = Join-Path $HOME "Downloads"
$categories = @{
    "Images" = @("*.jpg", "*.png", "*.gif", "*.bmp")
    "Documents" = @("*.pdf", "*.docx", "*.xlsx", "*.txt")
    "Archives" = @("*.zip", "*.tar", "*.gz", "*.7z")
    "Scripts" = @("*.ps1", "*.sh", "*.py")
}

foreach ($category in $categories.Keys) {
    $destDir = Join-Path $sourceDir $category
    if (-not (Test-Path $destDir)) {
        New-Item -ItemType Directory -Path $destDir | Out-Null
    }

    foreach ($pattern in $categories[$category]) {
        Get-ChildItem -Path $sourceDir -Filter $pattern | ForEach-Object {
            Move-Item $_.FullName -Destination $destDir
            Write-Host "Moved: $($_.Name) -> $category"
        }
    }
}
```

### 5.2 重複ファイルの検出

```powershell
# ハッシュ値で重複ファイルを検出
$files = Get-ChildItem -Path $HOME/Documents -Recurse -File
$hashes = @{}

foreach ($file in $files) {
    $hash = (Get-FileHash $file.FullName).Hash
    if ($hashes.ContainsKey($hash)) {
        Write-Host "Duplicate found: $($file.FullName)" -ForegroundColor Yellow
        Write-Host "  Original: $($hashes[$hash])" -ForegroundColor Gray
    } else {
        $hashes[$hash] = $file.FullName
    }
}
```

### 5.3 古いファイルの削除

```powershell
# 90日以上古いファイルを削除（確認付き）
$threshold = (Get-Date).AddDays(-90)
$oldFiles = Get-ChildItem -Path $HOME/temp -Recurse |
    Where-Object { $_.LastWriteTime -lt $threshold }

if ($oldFiles.Count -gt 0) {
    Write-Host "Found $($oldFiles.Count) old files" -ForegroundColor Yellow
    $confirm = Read-Host "Delete these files? (yes/no)"

    if ($confirm -eq "yes") {
        $oldFiles | Remove-Item -Force
        Write-Host "Deleted $($oldFiles.Count) files" -ForegroundColor Green
    }
}
```

---

## 6. プロセス監視

### 6.1 特定プロセスの監視

```powershell
# プロセスが起動しているか確認
$processName = "nginx"
$process = Get-Process -Name $processName -ErrorAction SilentlyContinue

if ($process) {
    Write-Host "✓ $processName is running (PID: $($process.Id))" -ForegroundColor Green
} else {
    Write-Host "✗ $processName is not running" -ForegroundColor Red
}
```

### 6.2 CPU使用率の継続監視

```powershell
# 10秒ごとにCPU使用率をチェック（無限ループ）
while ($true) {
    Clear-Host
    Write-Host "=== Top CPU Processes ===" -ForegroundColor Cyan
    Get-Process |
        Sort-Object CPU -Descending |
        Select-Object -First 5 Name, CPU,
            @{Name="Memory(MB)"; Expression={[math]::Round($_.WorkingSet/1MB, 2)}} |
        Format-Table -AutoSize

    Start-Sleep -Seconds 10
}
```

---

## 7. レポート生成

### 7.1 HTMLレポートの生成

```powershell
# システム情報をHTMLレポートに出力
$report = @{
    "Date" = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "Hostname" = $env:COMPUTERNAME ?? (hostname)
    "OS" = [System.Environment]::OSVersion.VersionString
    "PowerShell Version" = $PSVersionTable.PSVersion.ToString()
}

$html = @"
<html>
<head><title>System Report</title></head>
<body>
<h1>System Report</h1>
<table border='1'>
$(foreach ($key in $report.Keys) {
    "<tr><td><b>$key</b></td><td>$($report[$key])</td></tr>"
})
</table>
</body>
</html>
"@

$html | Set-Content "report.html"
Write-Host "Report generated: report.html"
```

### 7.2 ファイル統計レポート

```powershell
# ディレクトリ内のファイル統計
$stats = Get-ChildItem -Path . -Recurse -File |
    Group-Object Extension |
    Select-Object Name, Count,
        @{Name="TotalSize(MB)"; Expression={[math]::Round(($_.Group | Measure-Object Length -Sum).Sum/1MB, 2)}}

$stats | Format-Table -AutoSize
$stats | Export-Csv "file_stats.csv" -NoTypeInformation
```

---

## 8. API呼び出し

### 8.1 REST APIの呼び出し（GET）

```powershell
# JSONデータを取得
$response = Invoke-RestMethod -Uri "https://api.github.com/users/octocat"
Write-Host "Name: $($response.name)"
Write-Host "Public Repos: $($response.public_repos)"
```

### 8.2 REST APIへのPOST

```powershell
# JSON形式でPOST
$body = @{
    title = "Test"
    body = "This is a test"
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "https://jsonplaceholder.typicode.com/posts" `
    -Method Post `
    -Body $body `
    -ContentType "application/json"

Write-Host "Created post with ID: $($response.id)"
```

### 8.3 認証付きAPI呼び出し

```powershell
# Bearer Token認証
$token = "your_token_here"
$headers = @{
    "Authorization" = "Bearer $token"
    "Accept" = "application/json"
}

$response = Invoke-RestMethod -Uri "https://api.example.com/data" -Headers $headers
$response | ConvertTo-Json
```

---

## 9. テキスト処理

### 9.1 複数ファイルの一括置換

```powershell
# すべての.txtファイル内の文字列を置換
Get-ChildItem -Filter "*.txt" | ForEach-Object {
    $content = Get-Content $_.FullName
    $updated = $content -replace "old_text", "new_text"
    $updated | Set-Content $_.FullName
    Write-Host "Updated: $($_.Name)"
}
```

### 9.2 行番号付きで表示

```powershell
# ファイルに行番号を付けて表示
$lines = Get-Content "script.ps1"
for ($i = 0; $i -lt $lines.Count; $i++) {
    Write-Host ("{0,4}: {1}" -f ($i + 1), $lines[$i])
}
```

### 9.3 空行の削除

```powershell
# 空行を削除して新しいファイルに保存
Get-Content "input.txt" |
    Where-Object { $_.Trim() -ne "" } |
    Set-Content "output.txt"
```

---

## 10. 日常タスク自動化

### 10.1 朝のセットアップスクリプト

```powershell
# 開発環境を一括起動
Write-Host "Starting development environment..." -ForegroundColor Cyan

# 1. プロジェクトディレクトリに移動
Set-Location (Join-Path $HOME "projects/myapp")

# 2. Gitの最新状態を取得
git pull origin main

# 3. 依存関係を更新
npm install

# 4. 開発サーバーを起動
Start-Process pwsh -ArgumentList "-NoExit", "-Command", "npm run dev"

Write-Host "Development environment ready!" -ForegroundColor Green
```

### 10.2 終業時のクリーンアップ

```powershell
# 1. 未保存の変更を確認
$status = git status --porcelain
if ($status) {
    Write-Host "Warning: You have uncommitted changes!" -ForegroundColor Yellow
    git status
}

# 2. 一時ファイルを削除
Remove-Item -Path (Join-Path $HOME "temp/*") -Recurse -Force

# 3. ログファイルをアーカイブ
$date = Get-Date -Format "yyyyMMdd"
Compress-Archive -Path "logs/*.log" -DestinationPath "logs/archive_$date.zip"
Remove-Item "logs/*.log"

Write-Host "Cleanup completed!" -ForegroundColor Green
```

### 10.3 定期実行スクリプト（cronやタスクスケジューラで使用）

```powershell
# 毎日実行：ログローテーション
$logDir = Join-Path $HOME "logs"
$archiveDir = Join-Path $logDir "archive"

if (-not (Test-Path $archiveDir)) {
    New-Item -ItemType Directory -Path $archiveDir | Out-Null
}

$yesterday = (Get-Date).AddDays(-1).ToString("yyyyMMdd")
Get-ChildItem -Path $logDir -Filter "*.log" | ForEach-Object {
    $archiveName = "{0}_{1}.log" -f $_.BaseName, $yesterday
    Move-Item $_.FullName -Destination (Join-Path $archiveDir $archiveName)
}

Write-Host "Log rotation completed: $yesterday"
```

---

## 使い方のヒント

### クロスプラットフォーム対応
すべてのレシピは Windows/Linux/macOS で動作します。

### カスタマイズ
- パスは `$HOME` を使用（ユーザーディレクトリ）
- `Join-Path` でパスを結合（OS依存の区切り文字を自動処理）

### エラーハンドリング
実務では必ず `try-catch` でエラーハンドリングを追加：

```powershell
try {
    # 処理
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}
```

### デバッグ
問題が起きたら `-Verbose` や `-Debug` フラグを追加：

```powershell
Get-ChildItem -Verbose
```

---

## さらに学ぶ

- **[BEST-PRACTICES.md](BEST-PRACTICES.md)** - コーディング規約とベストプラクティス
- **[05-advanced.md](../05-advanced.md)** - エラーハンドリング、正規表現、モジュール
- **[CHEATSHEET.md](CHEATSHEET.md)** - クイックリファレンス

---

**実務で使って、PowerShellをマスターしましょう！**
