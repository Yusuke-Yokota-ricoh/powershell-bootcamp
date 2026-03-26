#!/usr/bin/env pwsh
# レベル1: 穴埋め問題 ★
# 基本構文を覚えよう

Write-Host "=== レベル1: 穴埋め問題 ===" -ForegroundColor Green

# ============================================
# 問題1: 変数に値を代入してください
# ============================================

Write-Host "`n[問題1] 変数の代入" -ForegroundColor Cyan

# TODO: 変数$nameに自分の名前を代入（文字列は "" で囲みます）
$name = "ここに自分の名前"

# TODO: 変数$ageに自分の年齢を代入（数値はそのまま書きます）
$age = 0

Write-Host "私の名前は${name}で、${age}歳です。"


# ============================================
# 問題2: 配列を完成させてください
# ============================================

Write-Host "`n[問題2] 配列の作成" -ForegroundColor Cyan

# TODO: 好きな色を3つ入れてください（文字列をカンマで区切ります）
$colors = @("色1", "色2", "色3")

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

# TODO: 合計金額を計算して$totalに代入（$price * $quantity）
$total = 0

Write-Host "単価: ${price}円"
Write-Host "数量: ${quantity}個"
Write-Host "合計: ${total}円"


Write-Host "`n=== 完了 ===" -ForegroundColor Green
Write-Host "解答例: pwsh exercises/solutions/ch01-basics-level1.ps1"
