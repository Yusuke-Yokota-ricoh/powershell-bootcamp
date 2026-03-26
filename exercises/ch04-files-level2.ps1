#!/usr/bin/env pwsh
# レベル2: ファイル操作のエラー修正 ★★

Write-Host "=== レベル2: エラー修正 ===" -ForegroundColor Yellow

$testDir = Join-Path $HOME "ps_exercise_level2"
if (-not (Test-Path $testDir)) {
    New-Item -Path $testDir -ItemType Directory | Out-Null
}

Write-Host "作業ディレクトリ: $testDir`n" -ForegroundColor Gray

# ============================================
# 問題1: パスの結合エラー
# ============================================

Write-Host "[問題1] パスの結合エラー" -ForegroundColor Cyan

# このコードにはエラーがあります。修正してください
# ヒント: Windowsとの互換性がありません
$filePath = $testDir + "/" + "test.txt"
Write-Host "パス: $filePath"


# ============================================
# 問題2: ファイル作成のパラメータエラー
# ============================================

Write-Host "`n[問題2] ファイル作成のパラメータエラー" -ForegroundColor Cyan

$file2 = Join-Path $testDir "file2.txt"

# このコードにはエラーがあります。修正してください
# ヒント: ItemTypeが間違っています
New-Item -Path $file2 -ItemType Folder


# ============================================
# 問題3: Get-Content の使い方エラー
# ============================================

Write-Host "`n[問題3] ファイル読み込みエラー" -ForegroundColor Cyan

# まず正しいファイルを作成
$file3 = Join-Path $testDir "data.txt"
Set-Content -Path $file3 -Value "Test Data"

# このコードにはエラーがあります。修正してください
# ヒント: -Path パラメータが必要です
$content = Get-Content $file3Path
Write-Host "内容: $content"


# ============================================
# 問題4: Remove-Item の安全性エラー
# ============================================

Write-Host "`n[問題4] 削除操作の安全性" -ForegroundColor Cyan

$dirToRemove = Join-Path $testDir "deleteme"
New-Item -Path $dirToRemove -ItemType Directory | Out-Null
Set-Content -Path (Join-Path $dirToRemove "file.txt") -Value "data"

# このコードは動きますが、安全ではありません
# ヒント: ディレクトリとその中身を削除するにはオプションが必要です
Remove-Item -Path $dirToRemove


Write-Host "`n=== 完了 ===" -ForegroundColor Yellow
Write-Host "解答例: pwsh exercises/solutions/ch04-files-level2.ps1"
Write-Host "`n作業ディレクトリ: $testDir" -ForegroundColor Gray
Write-Host "（不要な場合は削除してください: Remove-Item '$testDir' -Recurse -Force）" -ForegroundColor Gray
