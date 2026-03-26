#!/usr/bin/env pwsh
# レベル1: ファイル操作の基本 - 穴埋め問題 ★

Write-Host "=== レベル1: ファイル操作の基本 ===" -ForegroundColor Green

# テスト用ディレクトリ
$testDir = Join-Path $HOME "ps_exercise_level1"
if (-not (Test-Path $testDir)) {
    New-Item -Path $testDir -ItemType Directory | Out-Null
}

Write-Host "作業ディレクトリ: $testDir`n" -ForegroundColor Gray

# ============================================
# 問題1: ファイルの作成
# ============================================

Write-Host "[問題1] ファイルの作成" -ForegroundColor Cyan

$file1 = Join-Path $testDir "test.txt"

# TODO: New-Itemを使ってファイルを作成してください
New-Item -Path ここにパスを書く -ItemType ここに種類を書く

if (Test-Path $file1) {
    Write-Host "✓ ファイル作成成功" -ForegroundColor Green
}


# ============================================
# 問題2: ファイルへの書き込み
# ============================================

Write-Host "`n[問題2] ファイルへの書き込み" -ForegroundColor Cyan

# TODO: Set-Contentを使って"Hello, PowerShell!"を書き込んでください
Set-Content -Path ここにパスを書く -Value ここに内容を書く

$content = Get-Content $file1
Write-Host "ファイルの内容: $content"


# ============================================
# 問題3: ファイルのコピー
# ============================================

Write-Host "`n[問題3] ファイルのコピー" -ForegroundColor Cyan

$copyFile = Join-Path $testDir "copy.txt"

# TODO: Copy-Itemを使ってファイルをコピーしてください
Copy-Item -Path ここにコピー元を書く -Destination ここにコピー先を書く

if (Test-Path $copyFile) {
    Write-Host "✓ コピー成功" -ForegroundColor Green
}


# ============================================
# 問題4: ファイルの存在確認
# ============================================

Write-Host "`n[問題4] ファイルの存在確認" -ForegroundColor Cyan

# TODO: Test-Pathを使って存在を確認してください
$exists = Test-Path -Path ここにパスを書く

Write-Host "test.txtは存在する: $exists"


Write-Host "`n=== 完了 ===" -ForegroundColor Green
Write-Host "解答例: pwsh exercises/solutions/ch04-files-level1.ps1"
Write-Host "`n作業ディレクトリ: $testDir" -ForegroundColor Gray
Write-Host "（不要な場合は削除してください: Remove-Item '$testDir' -Recurse）" -ForegroundColor Gray
