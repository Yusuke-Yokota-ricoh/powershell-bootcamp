#!/usr/bin/env pwsh
# ファイル操作の例

Write-Host "=== PowerShell ファイル操作 ===" -ForegroundColor Cyan

# テスト用の一時ディレクトリを作成
$testDir = Join-Path $HOME "powershell_file_test"
if (Test-Path $testDir) {
    Remove-Item -Path $testDir -Recurse -Force
}
New-Item -Path $testDir -ItemType Directory | Out-Null

Write-Host "テストディレクトリ: $testDir" -ForegroundColor Gray

# ============================================
# 例1: ファイルの作成と書き込み
# ============================================

Write-Host "`n[例1] ファイルの作成と書き込み" -ForegroundColor Green

$file1 = Join-Path $testDir "test1.txt"
Set-Content -Path $file1 -Value "Hello, PowerShell!"

Write-Host "ファイル作成: $file1"
Write-Host "内容: $(Get-Content $file1)"


# ============================================
# 例2: 複数行の書き込み
# ============================================

Write-Host "`n[例2] 複数行の書き込み" -ForegroundColor Green

$file2 = Join-Path $testDir "lines.txt"
$lines = @("Line 1", "Line 2", "Line 3")
Set-Content -Path $file2 -Value $lines

Write-Host "ファイル内容:"
Get-Content $file2 | ForEach-Object { Write-Host "  $_" }


# ============================================
# 例3: ファイルへの追記
# ============================================

Write-Host "`n[例3] ファイルへの追記" -ForegroundColor Green

Add-Content -Path $file2 -Value "Line 4"
Add-Content -Path $file2 -Value "Line 5"

Write-Host "追記後の内容:"
Get-Content $file2 | ForEach-Object { Write-Host "  $_" }


# ============================================
# 例4: ファイルのコピー
# ============================================

Write-Host "`n[例4] ファイルのコピー" -ForegroundColor Green

$copyFile = Join-Path $testDir "copy.txt"
Copy-Item -Path $file1 -Destination $copyFile

Write-Host "コピー元: $file1"
Write-Host "コピー先: $copyFile"
Write-Host "コピーの内容: $(Get-Content $copyFile)"


# ============================================
# 例5: ファイルのリネーム（移動）
# ============================================

Write-Host "`n[例5] ファイルのリネーム" -ForegroundColor Green

$renameFile = Join-Path $testDir "renamed.txt"
Move-Item -Path $copyFile -Destination $renameFile

Write-Host "リネーム: copy.txt → renamed.txt"
Write-Host "存在確認 copy.txt: $(Test-Path $copyFile)"
Write-Host "存在確認 renamed.txt: $(Test-Path $renameFile)"


# ============================================
# 例6: ディレクトリの作成とファイル一覧
# ============================================

Write-Host "`n[例6] ディレクトリの作成" -ForegroundColor Green

$subDir = Join-Path $testDir "subdir"
New-Item -Path $subDir -ItemType Directory | Out-Null

# サブディレクトリにファイルを作成
1..3 | ForEach-Object {
    $fileName = Join-Path $subDir "file$_.txt"
    Set-Content -Path $fileName -Value "This is file $_"
}

Write-Host "サブディレクトリのファイル一覧:"
Get-ChildItem -Path $subDir | ForEach-Object {
    Write-Host "  $($_.Name)"
}


# ============================================
# 例7: ファイル情報の取得
# ============================================

Write-Host "`n[例7] ファイル情報" -ForegroundColor Green

$fileInfo = Get-Item $file1
Write-Host "ファイル名: $($fileInfo.Name)"
Write-Host "フルパス: $($fileInfo.FullName)"
Write-Host "サイズ: $($fileInfo.Length) バイト"
Write-Host "作成日時: $($fileInfo.CreationTime)"
Write-Host "最終更新: $($fileInfo.LastWriteTime)"


# ============================================
# 例8: パスの操作
# ============================================

Write-Host "`n[例8] パスの操作" -ForegroundColor Green

$fullPath = $fileInfo.FullName
Write-Host "フルパス: $fullPath"
Write-Host "親ディレクトリ: $(Split-Path $fullPath -Parent)"
Write-Host "ファイル名: $(Split-Path $fullPath -Leaf)"

# パスの結合
$newPath = Join-Path $testDir "newdir" "newfile.txt"
Write-Host "結合したパス: $newPath"


# ============================================
# 例9: ファイルのフィルタリング
# ============================================

Write-Host "`n[例9] ファイルのフィルタリング" -ForegroundColor Green

# .txtファイルだけを取得
Write-Host ".txtファイル:"
Get-ChildItem -Path $testDir -Recurse -Filter "*.txt" |
    ForEach-Object { Write-Host "  $($_.FullName)" }


# ============================================
# 例10: テキスト検索
# ============================================

Write-Host "`n[例10] テキスト検索" -ForegroundColor Green

# "file"という文字列を含むファイルを検索
Write-Host "'file'を含むファイル:"
Get-ChildItem -Path $testDir -Recurse -Filter "*.txt" |
    Select-String -Pattern "file" |
    ForEach-Object { Write-Host "  $($_.Filename):$($_.LineNumber) - $($_.Line)" }


# ============================================
# クリーンアップ
# ============================================

Write-Host "`n[クリーンアップ]" -ForegroundColor Yellow
Write-Host "テストディレクトリを削除しますか？ (y/n)"
Write-Host "パス: $testDir" -ForegroundColor Gray

# 自動的にクリーンアップ（スクリプトなので）
Remove-Item -Path $testDir -Recurse -Force
Write-Host "テストディレクトリを削除しました" -ForegroundColor Green


Write-Host "`n=== 完了 ===" -ForegroundColor Cyan
