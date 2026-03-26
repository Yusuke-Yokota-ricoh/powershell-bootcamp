#!/usr/bin/env pwsh
# レベル2: ファイル操作のエラー修正 ★★ 【解答例】

Write-Host "=== レベル2: エラー修正 ===" -ForegroundColor Yellow

$testDir = Join-Path $HOME "ps_exercise_level2"
if (-not (Test-Path $testDir)) {
    New-Item -Path $testDir -ItemType Directory | Out-Null
}

Write-Host "作業ディレクトリ: $testDir`n" -ForegroundColor Gray

# 問題1: パスの結合エラー
Write-Host "[問題1] パスの結合エラー" -ForegroundColor Cyan

# 修正: Join-Pathを使う
$filePath = Join-Path $testDir "test.txt"
Write-Host "パス: $filePath"


# 問題2: ファイル作成のパラメータエラー
Write-Host "`n[問題2] ファイル作成のパラメータエラー" -ForegroundColor Cyan

$file2 = Join-Path $testDir "file2.txt"

# 修正: Folder → File
New-Item -Path $file2 -ItemType File | Out-Null
Write-Host "✓ ファイル作成成功" -ForegroundColor Green


# 問題3: Get-Content の使い方エラー
Write-Host "`n[問題3] ファイル読み込みエラー" -ForegroundColor Cyan

$file3 = Join-Path $testDir "data.txt"
Set-Content -Path $file3 -Value "Test Data"

# 修正: 変数名を修正（$file3Path → $file3）
$content = Get-Content $file3
Write-Host "内容: $content"


# 問題4: Remove-Item の安全性エラー
Write-Host "`n[問題4] 削除操作の安全性" -ForegroundColor Cyan

$dirToRemove = Join-Path $testDir "deleteme"
New-Item -Path $dirToRemove -ItemType Directory | Out-Null
Set-Content -Path (Join-Path $dirToRemove "file.txt") -Value "data"

# 修正: -Recurse を追加（ディレクトリの中身も削除）
Remove-Item -Path $dirToRemove -Recurse -Force
Write-Host "✓ ディレクトリ削除成功" -ForegroundColor Green


Write-Host "`n=== 完了 ===" -ForegroundColor Yellow
Write-Host "`n作業ディレクトリ: $testDir" -ForegroundColor Gray
