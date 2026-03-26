#!/usr/bin/env pwsh
# レベル3: 高度なトピックの実装 ★★★

Write-Host "=== レベル3: 実装問題 ===" -ForegroundColor Magenta

# ============================================
# 問題1: エラーハンドリング付き関数
# ============================================

Write-Host "`n[問題1] エラーハンドリング付き関数" -ForegroundColor Cyan

# TODO: 以下の要件を満たす関数 Divide-Numbers を実装してください
# - パラメータ: $Numerator, $Denominator
# - ゼロ除算の場合は Try-Catch でエラーをキャッチ
# - エラーメッセージを表示して $null を返す
# - 正常な場合は計算結果を返す

# ここに関数を実装してください

# テスト
Write-Host "10 ÷ 2 = $(Divide-Numbers -Numerator 10 -Denominator 2)"
Write-Host "10 ÷ 0 = $(Divide-Numbers -Numerator 10 -Denominator 0)"


# ============================================
# 問題2: 正規表現でデータ抽出
# ============================================

Write-Host "`n[問題2] 正規表現でデータ抽出" -ForegroundColor Cyan

$log = @"
2026-03-26 10:15:23 ERROR: Connection failed
2026-03-26 10:16:45 INFO: Retry attempt 1
2026-03-26 10:17:12 ERROR: Timeout occurred
2026-03-26 10:18:00 INFO: Connection successful
"@

# TODO: 正規表現を使って以下を実装してください
# 1. ERRORを含む行だけを抽出
# 2. 各行から時刻（HH:MM:SS）とメッセージを抽出
# 3. 結果を表示

# ここにコードを書いてください


# ============================================
# 問題3: パフォーマンス比較
# ============================================

Write-Host "`n[問題3] パフォーマンス比較" -ForegroundColor Cyan

$data = 1..10000

# TODO: 以下の2つの方法で偶数を抽出し、実行時間を比較してください
# 方法1: Where-Object を使う
# 方法2: foreach + if を使う
# それぞれの実行時間を表示

Write-Host "方法1: Where-Object"
# ここにコードを書いてください

Write-Host "`n方法2: foreach + if"
# ここにコードを書いてください


# ============================================
# 問題4: 簡単なモジュールの作成
# ============================================

Write-Host "`n[問題4] 簡単なモジュール" -ForegroundColor Cyan

# TODO: 以下の関数を含むモジュールファイルを作成してください
# ファイル名: MyMath.psm1
# 関数1: Add-Numbers ($A, $B) - 2つの数値の和を返す
# 関数2: Multiply-Numbers ($A, $B) - 2つの数値の積を返す
# Export-ModuleMemberで両方の関数をエクスポート

$moduleFile = Join-Path $HOME "MyMath.psm1"

# ここにモジュールファイルの内容を作成してください
$moduleContent = @"
ここにモジュールの内容を書く
"@

Set-Content -Path $moduleFile -Value $moduleContent

# モジュールをインポートしてテスト
Import-Module $moduleFile
Write-Host "5 + 3 = $(Add-Numbers -A 5 -B 3)"
Write-Host "5 × 3 = $(Multiply-Numbers -A 5 -B 3)"

# クリーンアップ
Remove-Module -Name MyMath
Remove-Item $moduleFile


Write-Host "`n=== 完了 ===" -ForegroundColor Magenta
Write-Host "解答例: pwsh exercises/solutions/ch05-advanced-level3.ps1"
