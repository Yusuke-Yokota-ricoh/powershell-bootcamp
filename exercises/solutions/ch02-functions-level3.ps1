#!/usr/bin/env pwsh
# レベル3: 関数の実装 ★★★ 【解答例】

Write-Host "=== レベル3: 関数の実装 ===" -ForegroundColor Magenta

# ============================================
# 問題1: 合計を計算する関数
# ============================================

Write-Host "`n[問題1] 配列の合計" -ForegroundColor Cyan

function Get-Sum {
    param(
        [array]$Numbers
    )

    $total = 0
    foreach ($num in $Numbers) {
        $total += $num
    }

    return $total
}

$numbers = @(1, 2, 3, 4, 5)
$total = Get-Sum -Numbers $numbers
Write-Host "合計: $total"


# ============================================
# 問題2: 最大値を見つける関数
# ============================================

Write-Host "`n[問題2] 最大値を見つける" -ForegroundColor Cyan

function Get-Maximum {
    param(
        [array]$Numbers
    )

    $max = $Numbers[0]
    foreach ($num in $Numbers) {
        if ($num -gt $max) {
            $max = $num
        }
    }

    return $max
}

$values = @(23, 45, 12, 67, 34)
$max = Get-Maximum -Numbers $values
Write-Host "最大値: $max"


# ============================================
# 問題3: 文字列を逆順にする関数
# ============================================

Write-Host "`n[問題3] 文字列の反転" -ForegroundColor Cyan

function Reverse-String {
    param(
        [string]$Text
    )

    $charArray = $Text.ToCharArray()
    [Array]::Reverse($charArray)
    return -join $charArray
}

$text = "PowerShell"
$reversed = Reverse-String -Text $text
Write-Host "元の文字列: $text"
Write-Host "逆順: $reversed"


# ============================================
# 問題4: パスワード検証関数
# ============================================

Write-Host "`n[問題4] パスワード検証" -ForegroundColor Cyan

function Test-Password {
    param(
        [string]$Password
    )

    if ($Password.Length -ge 8) {
        return $true
    } else {
        return $false
    }
}

$password1 = "short"
$password2 = "LongPassword123"

$result1 = Test-Password -Password $password1
$result2 = Test-Password -Password $password2

Write-Host "「$password1」: $result1"
Write-Host "「$password2」: $result2"


Write-Host "`n=== 完了 ===" -ForegroundColor Magenta
