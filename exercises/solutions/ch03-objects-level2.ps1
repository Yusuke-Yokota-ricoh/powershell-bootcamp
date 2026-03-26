#!/usr/bin/env pwsh
# レベル2: オブジェクト操作のエラー修正 ★★ 【解答例】

Write-Host "=== レベル2: エラー修正 ===" -ForegroundColor Yellow

# ============================================
# 問題1: パイプライン変数のエラー
# ============================================

Write-Host "`n[問題1] パイプライン変数" -ForegroundColor Cyan

# 修正: $item → $_
1..5 | ForEach-Object { $_ * 2 }


# ============================================
# 問題2: Where-Objectの条件エラー
# ============================================

Write-Host "`n[問題2] フィルタの条件" -ForegroundColor Cyan

# 修正: > → -gt
1..10 | Where-Object { $_ -gt 5 }


# ============================================
# 問題3: Select-Objectのパラメータエラー
# ============================================

Write-Host "`n[問題3] プロパティ選択" -ForegroundColor Cyan

$people = @(
    [PSCustomObject]@{ Name = "Taro"; Age = 25 }
    [PSCustomObject]@{ Name = "Hanako"; Age = 30 }
)

# 修正: -Property を追加
$people | Select-Object -Property Name


# ============================================
# 問題4: Measure-Objectのプロパティ指定エラー
# ============================================

Write-Host "`n[問題4] 合計の計算" -ForegroundColor Cyan

# 修正: 単純な数値配列なので -Property は不要
$numbers = @(1, 2, 3, 4, 5)
$result = $numbers | Measure-Object -Sum
Write-Host "合計: $($result.Sum)"


Write-Host "`n=== 完了 ===" -ForegroundColor Yellow
