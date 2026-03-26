#!/usr/bin/env pwsh
# レベル2: 関数のエラー修正 ★★

Write-Host "=== レベル2: 関数のエラー修正 ===" -ForegroundColor Yellow

# ============================================
# 問題1: 関数名の形式エラー
# ============================================

Write-Host "`n[問題1] 関数名の形式" -ForegroundColor Cyan

# このコードにはエラーがあります。修正してください
# ヒント: PowerShellの関数名は「動詞-名詞」形式が推奨
function user_info {
    param($Name, $Age)
    Write-Host "$Name ($Age歳)"
}

user_info -Name "Taro" -Age 25


# ============================================
# 問題2: パラメータブロックの位置
# ============================================

Write-Host "`n[問題2] パラメータの位置" -ForegroundColor Cyan

# このコードにはエラーがあります。修正してください
# ヒント: param() の位置に注目
function Add-Values {
    $sum = $A + $B
    param(
        [int]$A,
        [int]$B
    )
    return $sum
}

Add-Values -A 10 -B 5


# ============================================
# 問題3: 戻り値の問題
# ============================================

Write-Host "`n[問題3] 戻り値の扱い" -ForegroundColor Cyan

# このコードは意図した動作をしません。修正してください
# ヒント: Write-Hostは画面に出力するだけで、戻り値にはなりません
function Get-Double {
    param([int]$Number)
    Write-Host $Number * 2
}

$result = Get-Double -Number 5
Write-Host "結果: $result"  # 10と表示されるべき


# ============================================
# 問題4: スコープの問題
# ============================================

Write-Host "`n[問題4] スコープ" -ForegroundColor Cyan

# このコードはエラーになります。修正してください
# ヒント: 関数内で定義した変数は外から見えません
function Set-Value {
    $myValue = "Hello"
}

Set-Value
Write-Host $myValue  # "Hello"と表示したい


Write-Host "`n=== 完了 ===" -ForegroundColor Yellow
Write-Host "解答例: pwsh exercises/solutions/ch02-functions-level2.ps1"
