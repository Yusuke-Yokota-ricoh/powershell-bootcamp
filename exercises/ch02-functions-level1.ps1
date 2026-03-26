#!/usr/bin/env pwsh
# レベル1: 関数の基本 - 穴埋め問題 ★

Write-Host "=== レベル1: 関数の基本 ===" -ForegroundColor Green

# ============================================
# 問題1: シンプルな関数を完成させてください
# ============================================

Write-Host "`n[問題1] シンプルな関数" -ForegroundColor Cyan

# TODO: 「こんにちは！」と出力する関数 Say-Hi を完成させてください
function Say-Hi {
    Write-Host "ここにメッセージを書く"
}

Say-Hi


# ============================================
# 問題2: パラメータを追加してください
# ============================================

Write-Host "`n[問題2] パラメータの追加" -ForegroundColor Cyan

# TODO: $Name パラメータを追加してください
function Greet-User {
    param(
        # ここにパラメータを追加
    )
    Write-Host "Hello, $Name!"
}

Greet-User -Name "Taro"


# ============================================
# 問題3: デフォルト値を設定してください
# ============================================

Write-Host "`n[問題3] デフォルト値" -ForegroundColor Cyan

# TODO: $Name のデフォルト値を "Guest" にしてください
function Welcome-User {
    param(
        $Name  # ここにデフォルト値を設定
    )
    Write-Host "Welcome, $Name!"
}

Welcome-User           # Guestと表示されるべき
Welcome-User -Name "Taro"


# ============================================
# 問題4: 戻り値を返す関数
# ============================================

Write-Host "`n[問題4] 戻り値" -ForegroundColor Cyan

# TODO: 2つの数値の積を返す関数を完成させてください
function Multiply {
    param(
        [int]$A,
        [int]$B
    )
    # ここに計算結果を返すコードを書く
}

$result = Multiply -A 5 -B 3
Write-Host "5 × 3 = $result"


Write-Host "`n=== 完了 ===" -ForegroundColor Green
Write-Host "解答例: pwsh exercises/solutions/ch02-functions-level1.ps1"
