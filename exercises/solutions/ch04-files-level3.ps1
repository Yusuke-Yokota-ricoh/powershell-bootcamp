#!/usr/bin/env pwsh
# レベル3: ファイル操作の実装 ★★★ 【解答例】

Write-Host "=== レベル3: 実装問題 ===" -ForegroundColor Magenta

$testDir = Join-Path $HOME "ps_exercise_level3"
if (Test-Path $testDir) {
    Remove-Item -Path $testDir -Recurse -Force
}
New-Item -Path $testDir -ItemType Directory | Out-Null

Write-Host "作業ディレクトリ: $testDir`n" -ForegroundColor Gray

# 問題1: ログファイルへの書き込み
Write-Host "[問題1] ログファイルへの書き込み" -ForegroundColor Cyan

$logFile = Join-Path $testDir "app.log"

function Write-Log {
    param([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logEntry = "$timestamp - $Message"
    Add-Content -Path $logFile -Value $logEntry
}

Write-Log "アプリケーション起動"
Write-Log "データ処理中"
Write-Log "処理完了"

Write-Host "ログ内容:"
Get-Content $logFile | ForEach-Object { Write-Host "  $_" }


# 問題2: ディレクトリ構造の作成
Write-Host "`n[問題2] ディレクトリ構造の作成" -ForegroundColor Cyan

$dirs = @("src", "docs", "tests")
foreach ($dir in $dirs) {
    $dirPath = Join-Path $testDir $dir
    New-Item -Path $dirPath -ItemType Directory | Out-Null

    $readmePath = Join-Path $dirPath "README.txt"
    Set-Content -Path $readmePath -Value "This is the $dir directory"
}

Write-Host "作成したディレクトリ:"
Get-ChildItem -Path $testDir -Directory | ForEach-Object {
    Write-Host "  $($_.Name)/"
    Get-ChildItem -Path $_.FullName | ForEach-Object {
        Write-Host "    $($_.Name)"
    }
}


# 問題3: ファイルのバックアップ
Write-Host "`n[問題3] ファイルのバックアップ" -ForegroundColor Cyan

$sourceFile = Join-Path $testDir "important.txt"
Set-Content -Path $sourceFile -Value "重要なデータ"

$backupDir = Join-Path $testDir "backup"
New-Item -Path $backupDir -ItemType Directory | Out-Null

$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backupFile = Join-Path $backupDir "important_$timestamp.txt"
Copy-Item -Path $sourceFile -Destination $backupFile

Write-Host "バックアップ作成: $backupFile"


# 問題4: ファイルの検索と集計
Write-Host "`n[問題4] ファイルの検索と集計" -ForegroundColor Cyan

1..10 | ForEach-Object {
    $fileName = Join-Path $testDir "file$_.txt"
    Set-Content -Path $fileName -Value ("Line 1`nLine 2`nLine 3`nLine $_")
}

$totalLines = 0
Get-ChildItem -Path $testDir -Filter "*.txt" | ForEach-Object {
    $lineCount = (Get-Content $_.FullName | Measure-Object).Count
    Write-Host "$($_.Name): $lineCount 行"
    $totalLines += $lineCount
}

Write-Host "`n合計行数: $totalLines"


Write-Host "`n=== 完了 ===" -ForegroundColor Magenta
Write-Host "`n作業ディレクトリ: $testDir" -ForegroundColor Gray
