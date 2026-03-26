#!/usr/bin/env pwsh
# レベル1: 穴埋め問題 ★ 【解答例】

Write-Host "=== レベル1: 穴埋め問題 ===" -ForegroundColor Green

# ============================================
# 問題1: 変数に値を代入してください
# ============================================

Write-Host "`n[問題1] 変数の代入" -ForegroundColor Cyan

$name = "太郎"  # 自分の名前に変更してください
$age = 25       # 自分の年齢に変更してください

Write-Host "私の名前は${name}で、${age}歳です。"


# ============================================
# 問題2: 配列を完成させてください
# ============================================

Write-Host "`n[問題2] 配列の作成" -ForegroundColor Cyan

$colors = @("赤", "青", "緑")

Write-Host "好きな色:"
foreach ($color in $colors) {
    Write-Host "  - $color"
}


# ============================================
# 問題3: 計算結果を変数に入れてください
# ============================================

Write-Host "`n[問題3] 計算" -ForegroundColor Cyan

$price = 1000
$quantity = 3
$total = $price * $quantity

Write-Host "単価: ${price}円"
Write-Host "数量: ${quantity}個"
Write-Host "合計: ${total}円"


Write-Host "`n=== 完了 ===" -ForegroundColor Green
