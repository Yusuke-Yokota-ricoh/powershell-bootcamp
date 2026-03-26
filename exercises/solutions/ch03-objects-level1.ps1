#!/usr/bin/env pwsh
# レベル1: オブジェクト操作の基本 - 穴埋め問題 ★ 【解答例】

Write-Host "=== レベル1: オブジェクト操作の基本 ===" -ForegroundColor Green

# ============================================
# 問題1: Where-Objectで偶数を抽出
# ============================================

Write-Host "`n[問題1] 偶数の抽出" -ForegroundColor Cyan

1..20 | Where-Object { $_ % 2 -eq 0 }


# ============================================
# 問題2: ForEach-Objectで変換
# ============================================

Write-Host "`n[問題2] 各要素を3倍" -ForegroundColor Cyan

Write-Host "元の配列: 1, 2, 3, 4, 5"
Write-Host "3倍:"
1..5 | ForEach-Object { $_ * 3 }


# ============================================
# 問題3: Select-Objectで先頭を取得
# ============================================

Write-Host "`n[問題3] 先頭の要素" -ForegroundColor Cyan

Write-Host "最初の3つ:"
1..10 | Select-Object -First 3


# ============================================
# 問題4: Sort-Objectでソート
# ============================================

Write-Host "`n[問題4] 降順ソート" -ForegroundColor Cyan

$numbers = @(5, 2, 8, 1, 9, 3)
Write-Host "元の配列: $numbers"
Write-Host "降順:"
$numbers | Sort-Object -Descending


Write-Host "`n=== 完了 ===" -ForegroundColor Green
