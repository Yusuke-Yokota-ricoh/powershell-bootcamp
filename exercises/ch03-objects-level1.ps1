#!/usr/bin/env pwsh
# レベル1: オブジェクト操作の基本 - 穴埋め問題 ★

Write-Host "=== レベル1: オブジェクト操作の基本 ===" -ForegroundColor Green

# ============================================
# 問題1: Where-Objectで偶数を抽出
# ============================================

Write-Host "`n[問題1] 偶数の抽出" -ForegroundColor Cyan

# TODO: 1から20までの数字から偶数だけを抽出してください
# ヒント: $_ % 2 -eq 0 で偶数を判定
1..20 | Where-Object { ここに条件を書く }


# ============================================
# 問題2: ForEach-Objectで変換
# ============================================

Write-Host "`n[問題2] 各要素を3倍" -ForegroundColor Cyan

# TODO: 各要素を3倍にしてください
Write-Host "元の配列: 1, 2, 3, 4, 5"
Write-Host "3倍:"
1..5 | ForEach-Object { ここに処理を書く }


# ============================================
# 問題3: Select-Objectで先頭を取得
# ============================================

Write-Host "`n[問題3] 先頭の要素" -ForegroundColor Cyan

# TODO: -First オプションを使って最初の3つを取得してください
Write-Host "最初の3つ:"
1..10 | Select-Object ここにオプションを書く


# ============================================
# 問題4: Sort-Objectでソート
# ============================================

Write-Host "`n[問題4] 降順ソート" -ForegroundColor Cyan

$numbers = @(5, 2, 8, 1, 9, 3)
# TODO: -Descending オプションを使って降順にソートしてください
Write-Host "元の配列: $numbers"
Write-Host "降順:"
$numbers | Sort-Object ここにオプションを書く


Write-Host "`n=== 完了 ===" -ForegroundColor Green
Write-Host "解答例: pwsh exercises/solutions/ch03-objects-level1.ps1"
