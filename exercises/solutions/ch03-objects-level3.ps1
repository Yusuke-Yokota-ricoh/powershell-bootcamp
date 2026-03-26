#!/usr/bin/env pwsh
# レベル3: オブジェクト操作の実装 ★★★ 【解答例】

Write-Host "=== レベル3: 実装問題 ===" -ForegroundColor Magenta

# ============================================
# 問題1: 配列のフィルタリングとソート
# ============================================

Write-Host "`n[問題1] フィルタリングとソート" -ForegroundColor Cyan

$numbers = @(15, 8, 23, 4, 16, 42, 11, 7, 30)

Write-Host "元の配列: $numbers"
Write-Host "結果:"
$numbers |
    Where-Object { $_ -ge 10 } |
    Sort-Object -Descending |
    Select-Object -First 3


# ============================================
# 問題2: 文字列の処理
# ============================================

Write-Host "`n[問題2] 文字列の処理" -ForegroundColor Cyan

$words = @("apple", "banana", "kiwi", "strawberry", "grape")

Write-Host "元の配列: $words"
Write-Host "結果:"
$words |
    Where-Object { $_.Length -ge 5 } |
    ForEach-Object { $_.ToUpper() } |
    Sort-Object


# ============================================
# 問題3: データの集計
# ============================================

Write-Host "`n[問題3] データの集計" -ForegroundColor Cyan

$scores = @(85, 92, 78, 95, 88, 76, 90, 84)

Write-Host "点数: $scores"

$stats = $scores | Measure-Object -Sum -Average -Maximum -Minimum

Write-Host "合計: $($stats.Sum)"
Write-Host "平均: $($stats.Average)"
Write-Host "最高: $($stats.Maximum)"
Write-Host "最低: $($stats.Minimum)"


# ============================================
# 問題4: オブジェクトの作成とフィルタリング
# ============================================

Write-Host "`n[問題4] オブジェクトの作成" -ForegroundColor Cyan

$data = @("Taro:25:Tokyo", "Hanako:30:Osaka", "Jiro:22:Nagoya", "Sakura:28:Tokyo")

Write-Host "25歳以上:"
$data |
    ForEach-Object {
        $parts = $_ -split ":"
        [PSCustomObject]@{
            Name = $parts[0]
            Age = [int]$parts[1]
            City = $parts[2]
        }
    } |
    Where-Object { $_.Age -ge 25 } |
    Select-Object -Property Name, Age


Write-Host "`n=== 完了 ===" -ForegroundColor Magenta
