#!/usr/bin/env pwsh
# レベル4: ファイル操作の応用 ★★★★

Write-Host "=== レベル4: 応用問題 ===" -ForegroundColor Red

$testDir = Join-Path $HOME "ps_exercise_level4"
if (Test-Path $testDir) {
    Remove-Item -Path $testDir -Recurse -Force
}
New-Item -Path $testDir -ItemType Directory | Out-Null

Write-Host "作業ディレクトリ: $testDir`n" -ForegroundColor Gray

# ============================================
# 問題1: ログローテーション
# ============================================

Write-Host "[問題1] ログローテーション" -ForegroundColor Cyan

# TODO: ログローテーション機能を実装してください
# 要件:
# 1. app.logファイルに10行のログを書き込む
# 2. ファイルサイズが100バイトを超えたら、app.log.1にリネーム
# 3. 新しいapp.logを作成して続きを書き込む
# 4. 最大3世代のバックアップを保持（app.log.1, app.log.2, app.log.3）
#
# ヒント:
# - Get-Item でファイルサイズを確認
# - Move-Item でリネーム
# - バックアップの世代管理に注意

Write-Host "ログローテーションを実装してください"
# ここにコードを書いてください


# ============================================
# 問題2: 古いファイルのクリーンアップ
# ============================================

Write-Host "`n[問題2] 古いファイルのクリーンアップ" -ForegroundColor Cyan

# テストファイルを作成（異なる日時で）
$cleanupDir = Join-Path $testDir "cleanup"
New-Item -Path $cleanupDir -ItemType Directory | Out-Null

1..5 | ForEach-Object {
    $file = Join-Path $cleanupDir "old$_.log"
    New-Item -Path $file -ItemType File | Out-Null
    # ファイルの更新日時を過去に設定
    (Get-Item $file).LastWriteTime = (Get-Date).AddDays(-1 * $_)
}

# TODO: 以下を実装してください
# 1. 3日以上前のファイルを検索
# 2. 該当ファイルのリストを表示
# 3. 削除する前に確認メッセージを表示
# 4. ユーザーが'y'を入力したら削除

Write-Host "古いファイルのクリーンアップを実装してください"
# ここにコードを書いてください


# ============================================
# 問題3: CSVファイルの処理と集計
# ============================================

Write-Host "`n[問題3] CSVファイルの処理" -ForegroundColor Cyan

# CSVファイルを作成
$csvFile = Join-Path $testDir "sales.csv"
$csvData = @"
Date,Product,Quantity,Price
2026-01-01,Apple,10,100
2026-01-01,Banana,20,50
2026-01-02,Apple,15,100
2026-01-02,Orange,10,80
2026-01-03,Banana,25,50
"@
Set-Content -Path $csvFile -Value $csvData

# TODO: 以下を実装してください
# 1. CSVファイルを読み込む（Import-Csv）
# 2. 各行の売上（Quantity × Price）を計算
# 3. 商品ごとの売上合計を集計
# 4. 結果を新しいCSVファイルに出力
#
# 出力形式:
# Product,TotalSales
# Apple,2500
# Banana,2250
# Orange,800

Write-Host "CSVファイル処理を実装してください"
# ここにコードを書いてください


# ============================================
# 問題4: ディレクトリの同期
# ============================================

Write-Host "`n[問題4] ディレクトリの同期" -ForegroundColor Cyan

# ソースとターゲットディレクトリを作成
$sourceDir = Join-Path $testDir "source"
$targetDir = Join-Path $testDir "target"
New-Item -Path $sourceDir -ItemType Directory | Out-Null
New-Item -Path $targetDir -ItemType Directory | Out-Null

# ソースにファイルを作成
1..5 | ForEach-Object {
    Set-Content -Path (Join-Path $sourceDir "file$_.txt") -Value "Content $_"
}

# ターゲットに古いファイルを作成
Set-Content -Path (Join-Path $targetDir "file1.txt") -Value "Old Content"
Set-Content -Path (Join-Path $targetDir "old_file.txt") -Value "To be deleted"

# TODO: 簡易同期機能を実装してください
# 1. ソースディレクトリの全ファイルをターゲットにコピー
# 2. ターゲットにあってソースにないファイルは削除
# 3. 同期の結果（コピー数、削除数）を表示
#
# ヒント:
# - Compare-Object でディレクトリの差分を取得
# - または愚直に実装（すべてコピー → ソースにないファイルを削除）

Write-Host "ディレクトリ同期を実装してください"
# ここにコードを書いてください


# ============================================
# 問題5: テキストファイルの一括置換
# ============================================

Write-Host "`n[問題5] テキストファイルの一括置換" -ForegroundColor Cyan

# テストファイルを作成
$replaceDir = Join-Path $testDir "replace"
New-Item -Path $replaceDir -ItemType Directory | Out-Null

1..3 | ForEach-Object {
    $content = @"
TODO: Implement feature $_
This is a test file.
TODO: Add error handling
"@
    Set-Content -Path (Join-Path $replaceDir "task$_.txt") -Value $content
}

# TODO: 以下を実装してください
# 1. $replaceDir内のすべての.txtファイルを検索
# 2. 各ファイル内の "TODO:" を "DONE:" に置換
# 3. 置換したファイルと置換数を表示
#
# ヒント:
# - Get-Content でファイルを読み込み
# - -replace で文字列置換
# - Set-Content で書き戻し

Write-Host "一括置換を実装してください"
# ここにコードを書いてください


Write-Host "`n=== 完了 ===" -ForegroundColor Red
Write-Host "解答例: pwsh exercises/solutions/ch04-files-level4.ps1"
Write-Host "`n作業ディレクトリ: $testDir" -ForegroundColor Gray
