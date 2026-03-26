#!/usr/bin/env pwsh
# レベル3: 指示から実装 ★★★ 【解答例】

Write-Host "=== レベル3: 指示から実装 ===" -ForegroundColor Magenta

# ============================================
# 問題1: 3の倍数を出力
# ============================================

Write-Host "`n[問題1] 3の倍数" -ForegroundColor Cyan

Write-Host "3の倍数:"
for ($i = 1; $i -le 20; $i++) {
    if ($i % 3 -eq 0) {
        Write-Host $i
    }
}


# ============================================
# 問題2: 配列から特定の要素を探す
# ============================================

Write-Host "`n[問題2] 配列の検索" -ForegroundColor Cyan

$fruits = @("apple", "banana", "orange", "grape", "melon")

foreach ($fruit in $fruits) {
    if ($fruit -eq "orange") {
        Write-Host "見つかりました: $fruit"
    }
}


# ============================================
# 問題3: 温度によるメッセージ分岐
# ============================================

Write-Host "`n[問題3] 温度判定" -ForegroundColor Cyan

$temperature = 25

Write-Host "現在の気温: ${temperature}度"
if ($temperature -ge 30) {
    Write-Host "暑い"
} elseif ($temperature -ge 20) {
    Write-Host "快適"
} elseif ($temperature -ge 10) {
    Write-Host "涼しい"
} else {
    Write-Host "寒い"
}


# ============================================
# 問題4: 偶数と奇数の判定
# ============================================

Write-Host "`n[問題4] 偶数・奇数判定" -ForegroundColor Cyan

for ($i = 1; $i -le 10; $i++) {
    if ($i % 2 -eq 0) {
        Write-Host "${i}: 偶数"
    } else {
        Write-Host "${i}: 奇数"
    }
}


Write-Host "`n=== 完了 ===" -ForegroundColor Magenta
