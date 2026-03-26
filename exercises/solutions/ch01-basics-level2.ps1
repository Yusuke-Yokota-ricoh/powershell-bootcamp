#!/usr/bin/env pwsh
# レベル2: エラー修正問題 ★★ 【解答例】

Write-Host "=== レベル2: エラー修正問題 ===" -ForegroundColor Yellow

# ============================================
# 問題1: 変数名のエラーを修正してください
# ============================================

Write-Host "`n[問題1] 変数名のエラー" -ForegroundColor Cyan

# 修正: 変数には $ をつける
$score = 85
Write-Host "スコア: $score"


# ============================================
# 問題2: 閉じ括弧の不足を修正してください
# ============================================

Write-Host "`n[問題2] 括弧のエラー" -ForegroundColor Cyan

# 修正: 条件式の閉じ括弧が不足していた
$number = 10
if ($number -gt 5) {
    Write-Host "$number は5より大きい"
}


# ============================================
# 問題3: 変数名のタイポを修正してください
# ============================================

Write-Host "`n[問題3] 変数名のタイポ" -ForegroundColor Cyan

# 修正: $mesage → $message（sが抜けていた）
$message = "Hello, PowerShell!"
Write-Host $message


# ============================================
# 問題4: 配列のアクセス方法を修正してください
# ============================================

Write-Host "`n[問題4] 配列のエラー" -ForegroundColor Cyan

# 修正: 配列変数にも $ が必要。また + での文字列連結より補間の方が自然
$fruits = @("apple", "banana", "orange")
Write-Host "最初の果物: $($fruits[0])"


# ============================================
# 問題5: 他の言語の比較演算子を修正してください
# ============================================

Write-Host "`n[問題5] 比較演算子の間違い" -ForegroundColor Cyan

# 修正: >= ではなく -ge を使う
$score = 80
if ($score -ge 60) {
    Write-Host "合格です"
}


Write-Host "`n=== 完了 ===" -ForegroundColor Yellow
