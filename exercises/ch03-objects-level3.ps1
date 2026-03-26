#!/usr/bin/env pwsh
# レベル3: オブジェクト操作の実装 ★★★

Write-Host "=== レベル3: 実装問題 ===" -ForegroundColor Magenta

# ============================================
# 問題1: 配列のフィルタリングとソート
# ============================================

Write-Host "`n[問題1] フィルタリングとソート" -ForegroundColor Cyan

$numbers = @(15, 8, 23, 4, 16, 42, 11, 7, 30)

# TODO: 以下の処理をパイプラインで実装してください
# 1. 10以上の数字だけを抽出
# 2. 降順にソート
# 3. 最初の3つを取得

Write-Host "元の配列: $numbers"
Write-Host "結果:"
# ここにコードを書いてください


# ============================================
# 問題2: 文字列の処理
# ============================================

Write-Host "`n[問題2] 文字列の処理" -ForegroundColor Cyan

$words = @("apple", "banana", "kiwi", "strawberry", "grape")

# TODO: 以下の処理を実装してください
# 1. 文字数が5文字以上のものだけを抽出
# 2. すべて大文字に変換
# 3. アルファベット順にソート

Write-Host "元の配列: $words"
Write-Host "結果:"
# ここにコードを書いてください


# ============================================
# 問題3: データの集計
# ============================================

Write-Host "`n[問題3] データの集計" -ForegroundColor Cyan

$scores = @(85, 92, 78, 95, 88, 76, 90, 84)

# TODO: 以下を計算してください
# 1. 合計点
# 2. 平均点
# 3. 最高点
# 4. 最低点
# ヒント: Measure-Object を使います

Write-Host "点数: $scores"
# ここにコードを書いてください
# Write-Host "合計: ???"
# Write-Host "平均: ???"
# Write-Host "最高: ???"
# Write-Host "最低: ???"


# ============================================
# 問題4: オブジェクトの作成とフィルタリング
# ============================================

Write-Host "`n[問題4] オブジェクトの作成" -ForegroundColor Cyan

# TODO: 以下のCSV形式のデータからオブジェクトを作成してください
# そして、年齢が25歳以上の人だけを抽出し、名前と年齢を表示してください

$data = @("Taro:25:Tokyo", "Hanako:30:Osaka", "Jiro:22:Nagoya", "Sakura:28:Tokyo")

Write-Host "25歳以上:"
# ここにコードを書いてください
# ヒント:
# 1. ForEach-Object で各行を処理
# 2. -split ":" で分割
# 3. PSCustomObject でオブジェクト作成
# 4. Where-Object でフィルタリング
# 5. Select-Object でプロパティ選択


Write-Host "`n=== 完了 ===" -ForegroundColor Magenta
Write-Host "解答例: pwsh exercises/solutions/ch03-objects-level3.ps1"
