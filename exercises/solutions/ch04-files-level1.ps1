#!/usr/bin/env pwsh
# レベル1: ファイル操作の基本 - 穴埋め問題 ★ 【解答例】

Write-Host "=== レベル1: ファイル操作の基本 ===" -ForegroundColor Green

$testDir = Join-Path $HOME "ps_exercise_level1"
if (-not (Test-Path $testDir)) {
    New-Item -Path $testDir -ItemType Directory | Out-Null
}

Write-Host "作業ディレクトリ: $testDir`n" -ForegroundColor Gray

# 問題1: ファイルの作成
Write-Host "[問題1] ファイルの作成" -ForegroundColor Cyan

$file1 = Join-Path $testDir "test.txt"
New-Item -Path $file1 -ItemType File | Out-Null

if (Test-Path $file1) {
    Write-Host "✓ ファイル作成成功" -ForegroundColor Green
}


# 問題2: ファイルへの書き込み
Write-Host "`n[問題2] ファイルへの書き込み" -ForegroundColor Cyan

Set-Content -Path $file1 -Value "Hello, PowerShell!"

$content = Get-Content $file1
Write-Host "ファイルの内容: $content"


# 問題3: ファイルのコピー
Write-Host "`n[問題3] ファイルのコピー" -ForegroundColor Cyan

$copyFile = Join-Path $testDir "copy.txt"
Copy-Item -Path $file1 -Destination $copyFile

if (Test-Path $copyFile) {
    Write-Host "✓ コピー成功" -ForegroundColor Green
}


# 問題4: ファイルの存在確認
Write-Host "`n[問題4] ファイルの存在確認" -ForegroundColor Cyan

$exists = Test-Path -Path $file1

Write-Host "test.txtは存在する: $exists"


Write-Host "`n=== 完了 ===" -ForegroundColor Green
Write-Host "`n作業ディレクトリ: $testDir" -ForegroundColor Gray
