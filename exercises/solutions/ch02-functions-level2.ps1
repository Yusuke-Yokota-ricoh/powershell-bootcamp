#!/usr/bin/env pwsh
# レベル2: 関数のエラー修正 ★★ 【解答例】

Write-Host "=== レベル2: 関数のエラー修正 ===" -ForegroundColor Yellow

# ============================================
# 問題1: 関数名の形式エラー
# ============================================

Write-Host "`n[問題1] 関数名の形式" -ForegroundColor Cyan

# 修正: 動詞-名詞形式に変更
function Get-UserInfo {
    param($Name, $Age)
    Write-Host "$Name ($Age歳)"
}

Get-UserInfo -Name "Taro" -Age 25


# ============================================
# 問題2: パラメータブロックの位置
# ============================================

Write-Host "`n[問題2] パラメータの位置" -ForegroundColor Cyan

# 修正: param() は関数の最初に書く
function Add-Values {
    param(
        [int]$A,
        [int]$B
    )
    $sum = $A + $B
    return $sum
}

$result = Add-Values -A 10 -B 5
Write-Host "10 + 5 = $result"


# ============================================
# 問題3: 戻り値の問題
# ============================================

Write-Host "`n[問題3] 戻り値の扱い" -ForegroundColor Cyan

# 修正: Write-Hostではなくreturnを使う
function Get-Double {
    param([int]$Number)
    return $Number * 2
}

$result = Get-Double -Number 5
Write-Host "結果: $result"


# ============================================
# 問題4: スコープの問題
# ============================================

Write-Host "`n[問題4] スコープ" -ForegroundColor Cyan

# 修正方法1: 関数から値を返す
function Get-Value {
    $myValue = "Hello"
    return $myValue
}

$result = Get-Value
Write-Host $result

# 修正方法2: グローバル変数を使う（推奨しない）
function Set-GlobalValue {
    $global:myValue = "Hello from global"
}

Set-GlobalValue
Write-Host $global:myValue


Write-Host "`n=== 完了 ===" -ForegroundColor Yellow
