#!/usr/bin/env pwsh
# レベル1: 関数の基本 - 穴埋め問題 ★ 【解答例】

Write-Host "=== レベル1: 関数の基本 ===" -ForegroundColor Green

# ============================================
# 問題1: シンプルな関数を完成させてください
# ============================================

Write-Host "`n[問題1] シンプルな関数" -ForegroundColor Cyan

function Say-Hi {
    Write-Host "こんにちは！"
}

Say-Hi


# ============================================
# 問題2: パラメータを追加してください
# ============================================

Write-Host "`n[問題2] パラメータの追加" -ForegroundColor Cyan

function Greet-User {
    param(
        $Name
    )
    Write-Host "Hello, $Name!"
}

Greet-User -Name "Taro"


# ============================================
# 問題3: デフォルト値を設定してください
# ============================================

Write-Host "`n[問題3] デフォルト値" -ForegroundColor Cyan

function Welcome-User {
    param(
        $Name = "Guest"
    )
    Write-Host "Welcome, $Name!"
}

Welcome-User
Welcome-User -Name "Taro"


# ============================================
# 問題4: 戻り値を返す関数
# ============================================

Write-Host "`n[問題4] 戻り値" -ForegroundColor Cyan

function Multiply {
    param(
        [int]$A,
        [int]$B
    )
    return $A * $B
}

$result = Multiply -A 5 -B 3
Write-Host "5 × 3 = $result"


Write-Host "`n=== 完了 ===" -ForegroundColor Green
