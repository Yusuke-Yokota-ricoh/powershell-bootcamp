#!/usr/bin/env pwsh
# レベル3: ファイル操作の実装 ★★★

Write-Host "=== レベル3: 実装問題 ===" -ForegroundColor Magenta

$testDir = Join-Path $HOME "ps_exercise_level3"
if (Test-Path $testDir) {
    Remove-Item -Path $testDir -Recurse -Force
}
New-Item -Path $testDir -ItemType Directory | Out-Null

Write-Host "作業ディレクトリ: $testDir`n" -ForegroundColor Gray

# ============================================
# 問題1: ログファイルへの書き込み
# ============================================

Write-Host "[問題1] ログファイルへの書き込み" -ForegroundColor Cyan

# TODO: 以下の要件を満たすログ機能を実装してください
# 1. ログファイルのパスを作成（$testDir/app.log）
# 2. 現在時刻を "yyyy-MM-dd HH:mm:ss" 形式で取得
# 3. "タイムスタンプ - メッセージ" の形式でログに追記
# 4. 3つのメッセージを記録
#    - "アプリケーション起動"
#    - "データ処理中"
#    - "処理完了"

Write-Host "ログ記録を実装してください"
# ここにコードを書いてください


# ============================================
# 問題2: ディレクトリ構造の作成
# ============================================

Write-Host "`n[問題2] ディレクトリ構造の作成" -ForegroundColor Cyan

# TODO: 以下のディレクトリ構造を作成してください
# $testDir/
#   ├── src/
#   ├── docs/
#   └── tests/
# それぞれのディレクトリに README.txt を作成（内容は任意）

Write-Host "ディレクトリ構造を作成してください"
# ここにコードを書いてください


# ============================================
# 問題3: ファイルのバックアップ
# ============================================

Write-Host "`n[問題3] ファイルのバックアップ" -ForegroundColor Cyan

# 元ファイルを作成
$sourceFile = Join-Path $testDir "important.txt"
Set-Content -Path $sourceFile -Value "重要なデータ"

# TODO: 以下を実装してください
# 1. backupディレクトリを作成
# 2. important.txtをバックアップ
# 3. バックアップファイル名は "important_YYYYMMDD_HHMMSS.txt" 形式

Write-Host "バックアップを実装してください"
# ここにコードを書いてください


# ============================================
# 問題4: ファイルの検索と集計
# ============================================

Write-Host "`n[問題4] ファイルの検索と集計" -ForegroundColor Cyan

# テストファイルを作成
1..10 | ForEach-Object {
    $fileName = Join-Path $testDir "file$_.txt"
    Set-Content -Path $fileName -Value ("Line 1`nLine 2`nLine 3`nLine $_")
}

# TODO: 以下を実装してください
# 1. $testDir内の.txtファイルをすべて取得
# 2. 各ファイルの行数をカウント
# 3. ファイル名と行数を表示
# 4. 全ファイルの合計行数を表示

Write-Host "ファイル検索と集計を実装してください"
# ここにコードを書いてください
# ヒント: Get-Content | Measure-Object で行数をカウント


Write-Host "`n=== 完了 ===" -ForegroundColor Magenta
Write-Host "解答例: pwsh exercises/solutions/ch04-files-level3.ps1"
Write-Host "`n作業ディレクトリ: $testDir" -ForegroundColor Gray
