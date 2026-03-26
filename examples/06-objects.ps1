#!/usr/bin/env pwsh
# オブジェクト操作の例

Write-Host "=== PowerShell オブジェクト操作 ===" -ForegroundColor Cyan

# ============================================
# 例1: パイプラインの基本
# ============================================

Write-Host "`n[例1] パイプラインの基本" -ForegroundColor Green

# 1から10までの偶数を抽出
Write-Host "偶数:"
1..10 | Where-Object { $_ % 2 -eq 0 }


# ============================================
# 例2: Select-Object
# ============================================

Write-Host "`n[例2] Select-Object" -ForegroundColor Green

# カスタムオブジェクトの配列
$people = @(
    [PSCustomObject]@{ Name = "Taro"; Age = 25; City = "Tokyo" }
    [PSCustomObject]@{ Name = "Hanako"; Age = 30; City = "Osaka" }
    [PSCustomObject]@{ Name = "Jiro"; Age = 22; City = "Nagoya" }
)

Write-Host "名前だけを抽出:"
$people | Select-Object -Property Name


# ============================================
# 例3: Where-Object (フィルタリング)
# ============================================

Write-Host "`n[例3] Where-Object" -ForegroundColor Green

Write-Host "25歳以上の人:"
$people | Where-Object { $_.Age -ge 25 }


# ============================================
# 例4: ForEach-Object
# ============================================

Write-Host "`n[例4] ForEach-Object" -ForegroundColor Green

Write-Host "各要素を2倍:"
1..5 | ForEach-Object { $_ * 2 }


# ============================================
# 例5: Measure-Object (統計)
# ============================================

Write-Host "`n[例5] Measure-Object" -ForegroundColor Green

$numbers = @(10, 20, 30, 40, 50)
$stats = $numbers | Measure-Object -Sum -Average -Maximum -Minimum

Write-Host "統計情報:"
Write-Host "  合計: $($stats.Sum)"
Write-Host "  平均: $($stats.Average)"
Write-Host "  最大: $($stats.Maximum)"
Write-Host "  最小: $($stats.Minimum)"


# ============================================
# 例6: Sort-Object
# ============================================

Write-Host "`n[例6] Sort-Object" -ForegroundColor Green

$fruits = @("banana", "apple", "kiwi", "strawberry")
Write-Host "元の配列: $fruits"
Write-Host "ソート後:"
$fruits | Sort-Object


# ============================================
# 例7: Group-Object
# ============================================

Write-Host "`n[例7] Group-Object" -ForegroundColor Green

Write-Host "偶数・奇数でグループ化:"
1..10 | Group-Object { if ($_ % 2 -eq 0) { "偶数" } else { "奇数" } }


# ============================================
# 例8: パイプラインの組み合わせ
# ============================================

Write-Host "`n[例8] パイプラインの組み合わせ" -ForegroundColor Green

Write-Host "1-20の数字 → 3の倍数 → 2倍 → 合計:"
$result = 1..20 |
    Where-Object { $_ % 3 -eq 0 } |
    ForEach-Object { $_ * 2 } |
    Measure-Object -Sum

Write-Host "合計: $($result.Sum)"


# ============================================
# 例9: PSCustomObject
# ============================================

Write-Host "`n[例9] PSCustomObject" -ForegroundColor Green

# 成績データを作成
$grades = @(
    [PSCustomObject]@{ Name = "Taro"; Math = 85; English = 90 }
    [PSCustomObject]@{ Name = "Hanako"; Math = 92; English = 88 }
    [PSCustomObject]@{ Name = "Jiro"; Math = 78; English = 95 }
)

Write-Host "成績表:"
$grades | ForEach-Object {
    $total = $_.Math + $_.English
    [PSCustomObject]@{
        Name = $_.Name
        Math = $_.Math
        English = $_.English
        Total = $total
        Average = $total / 2
    }
} | Sort-Object -Property Total -Descending


# ============================================
# 例10: 実用的なデータ処理
# ============================================

Write-Host "`n[例10] 実用的なデータ処理" -ForegroundColor Green

# CSVライクなデータを処理
$data = @("Taro:25:Tokyo", "Hanako:30:Osaka", "Jiro:22:Nagoya", "Sakura:28:Tokyo")

Write-Host "Tokyoに住む人:"
$data |
    ForEach-Object {
        $parts = $_ -split ":"
        [PSCustomObject]@{
            Name = $parts[0]
            Age = [int]$parts[1]
            City = $parts[2]
        }
    } |
    Where-Object { $_.City -eq "Tokyo" } |
    Select-Object -Property Name, Age


Write-Host "`n=== 完了 ===" -ForegroundColor Cyan
