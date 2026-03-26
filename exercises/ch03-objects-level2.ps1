#!/usr/bin/env pwsh
# レベル2: オブジェクト操作のエラー修正 ★★

Write-Host "=== レベル2: エラー修正 ===" -ForegroundColor Yellow

# ============================================
# 問題1: パイプライン変数のエラー
# ============================================

Write-Host "`n[問題1] パイプライン変数" -ForegroundColor Cyan

# このコードにはエラーがあります。修正してください
# ヒント: パイプライン内では現在の要素を表す特別な変数を使います
1..5 | ForEach-Object { $item * 2 }


# ============================================
# 問題2: Where-Objectの条件エラー
# ============================================

Write-Host "`n[問題2] フィルタの条件" -ForegroundColor Cyan

# このコードにはエラーがあります。修正してください
# ヒント: PowerShellの比較演算子を使います
1..10 | Where-Object { $_ > 5 }


# ============================================
# 問題3: Select-Objectのパラメータエラー
# ============================================

Write-Host "`n[問題3] プロパティ選択" -ForegroundColor Cyan

$people = @(
    [PSCustomObject]@{ Name = "Taro"; Age = 25 }
    [PSCustomObject]@{ Name = "Hanako"; Age = 30 }
)

# このコードにはエラーがあります。修正してください
# ヒント: -Property パラメータが必要です
$people | Select-Object Name


# ============================================
# 問題4: Measure-Objectのプロパティ指定エラー
# ============================================

Write-Host "`n[問題4] 合計の計算" -ForegroundColor Cyan

# このコードでは意図した結果が得られません。修正してください
# ヒント: 単純な数値の配列には -Property は不要です
$numbers = @(1, 2, 3, 4, 5)
$result = $numbers | Measure-Object -Property Value -Sum
Write-Host "合計: $($result.Sum)"


Write-Host "`n=== 完了 ===" -ForegroundColor Yellow
Write-Host "解答例: pwsh exercises/solutions/ch03-objects-level2.ps1"
