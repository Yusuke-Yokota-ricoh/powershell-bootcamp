#!/usr/bin/env pwsh
# レベル4: 応用問題 ★★★★ 【解答例】

Write-Host "=== レベル4: 応用問題 ===" -ForegroundColor Red

# ============================================
# 問題1: FizzBuzz
# ============================================

Write-Host "`n[問題1] FizzBuzz" -ForegroundColor Cyan

Write-Host "FizzBuzz:"
for ($i = 1; $i -le 30; $i++) {
    # 15の倍数を先にチェック（3と5の両方）
    if ($i % 15 -eq 0) {
        Write-Host "FizzBuzz"
    } elseif ($i % 3 -eq 0) {
        Write-Host "Fizz"
    } elseif ($i % 5 -eq 0) {
        Write-Host "Buzz"
    } else {
        Write-Host $i
    }
}


# ============================================
# 問題2: 九九の表
# ============================================

Write-Host "`n[問題2] 九九の表" -ForegroundColor Cyan

Write-Host "九九の表:"
for ($i = 1; $i -le 9; $i++) {
    $line = ""
    for ($j = 1; $j -le 9; $j++) {
        $result = $i * $j
        $line += "${i}x${j}=$result`t"
    }
    Write-Host $line
}


# ============================================
# 問題3: 配列の統計情報
# ============================================

Write-Host "`n[問題3] 統計計算" -ForegroundColor Cyan

$numbers = @(10, 25, 30, 15, 40, 5, 35, 20)

# 合計
$sum = 0
foreach ($num in $numbers) {
    $sum += $num
}

# 平均
$average = $sum / $numbers.Length

# 最大値
$max = $numbers[0]
foreach ($num in $numbers) {
    if ($num -gt $max) {
        $max = $num
    }
}

# 最小値
$min = $numbers[0]
foreach ($num in $numbers) {
    if ($num -lt $min) {
        $min = $num
    }
}

Write-Host "対象の配列: $numbers"
Write-Host "合計: $sum"
Write-Host "平均: $average"
Write-Host "最大値: $max"
Write-Host "最小値: $min"


# ============================================
# 問題4: パスワード強度チェック
# ============================================

Write-Host "`n[問題4] パスワード強度チェック" -ForegroundColor Cyan

$password = "MyPass123"

Write-Host "パスワード: $password"
Write-Host "文字数: $($password.Length)"

if ($password.Length -lt 8) {
    Write-Host "強度: 弱い"
} elseif ($password.Length -lt 12) {
    Write-Host "強度: 普通"
} else {
    Write-Host "強度: 強い"
}


Write-Host "`n=== 完了 ===" -ForegroundColor Red
