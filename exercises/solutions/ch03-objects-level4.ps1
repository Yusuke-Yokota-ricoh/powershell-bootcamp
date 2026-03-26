#!/usr/bin/env pwsh
# レベル4: オブジェクト操作の応用 ★★★★ 【解答例】

Write-Host "=== レベル4: 応用問題 ===" -ForegroundColor Red

# ============================================
# 問題1: データ変換とグループ化
# ============================================

Write-Host "`n[問題1] データ変換とグループ化" -ForegroundColor Cyan

$students = @(
    @{Name="Taro"; Subject="Math"; Score=85}
    @{Name="Taro"; Subject="English"; Score=90}
    @{Name="Hanako"; Subject="Math"; Score=92}
    @{Name="Hanako"; Subject="English"; Score=88}
    @{Name="Jiro"; Subject="Math"; Score=78}
    @{Name="Jiro"; Subject="English"; Score=95}
)

Write-Host "生徒別平均点（高い順）:"
$students |
    ForEach-Object { [PSCustomObject]$_ } |
    Group-Object -Property Name |
    ForEach-Object {
        [PSCustomObject]@{
            Name = $_.Name
            Average = ($_.Group | Measure-Object -Property Score -Average).Average
        }
    } |
    Sort-Object -Property Average -Descending


# ============================================
# 問題2: 複雑なフィルタリング
# ============================================

Write-Host "`n[問題2] 複雑なフィルタリング" -ForegroundColor Cyan

Write-Host "条件を満たす数字:"
1..100 |
    Where-Object {
        ($_ % 3 -eq 0 -or $_ % 5 -eq 0) -and ($_ % 15 -ne 0)
    } |
    Sort-Object


# ============================================
# 問題3: カスタム統計情報
# ============================================

Write-Host "`n[問題3] カスタム統計情報" -ForegroundColor Cyan

$temperatures = @(
    [PSCustomObject]@{ City="Tokyo"; Temp=25 }
    [PSCustomObject]@{ City="Osaka"; Temp=28 }
    [PSCustomObject]@{ City="Nagoya"; Temp=27 }
    [PSCustomObject]@{ City="Fukuoka"; Temp=30 }
    [PSCustomObject]@{ City="Sapporo"; Temp=20 }
)

Write-Host "気温統計:"

# 最高気温
$maxTemp = $temperatures | Sort-Object -Property Temp -Descending | Select-Object -First 1
Write-Host "最高気温: $($maxTemp.City) $($maxTemp.Temp)度"

# 最低気温
$minTemp = $temperatures | Sort-Object -Property Temp | Select-Object -First 1
Write-Host "最低気温: $($minTemp.City) $($minTemp.Temp)度"

# 平均気温
$avgTemp = ($temperatures | Measure-Object -Property Temp -Average).Average
Write-Host "平均気温: $avgTemp 度"

# 25度以上の都市数
$hotCities = ($temperatures | Where-Object { $_.Temp -ge 25 }).Count
Write-Host "25度以上の都市: $hotCities 都市"


# ============================================
# 問題4: データの集約と変換
# ============================================

Write-Host "`n[問題4] 売上データの集約" -ForegroundColor Cyan

$sales = @(
    "Apple:100:5"
    "Banana:50:10"
    "Orange:80:7"
    "Apple:100:3"
    "Banana:50:8"
    "Orange:80:5"
)

Write-Host "商品別売上（多い順）:"
$sales |
    ForEach-Object {
        $parts = $_ -split ":"
        [PSCustomObject]@{
            Product = $parts[0]
            Price = [int]$parts[1]
            Quantity = [int]$parts[2]
            Sales = [int]$parts[1] * [int]$parts[2]
        }
    } |
    Group-Object -Property Product |
    ForEach-Object {
        [PSCustomObject]@{
            Product = $_.Name
            TotalSales = ($_.Group | Measure-Object -Property Sales -Sum).Sum
        }
    } |
    Sort-Object -Property TotalSales -Descending


# ============================================
# 問題5: 上位N件の抽出と統計
# ============================================

Write-Host "`n[問題5] 上位N件の統計" -ForegroundColor Cyan

$numbers = 1..100

Write-Host "7の倍数の上位5件:"
$top5 = $numbers |
    Where-Object { $_ % 7 -eq 0 } |
    Sort-Object -Descending |
    Select-Object -First 5

Write-Host "数値: $top5"

$stats = $top5 | Measure-Object -Sum -Average
Write-Host "合計: $($stats.Sum)"
Write-Host "平均: $($stats.Average)"


Write-Host "`n=== 完了 ===" -ForegroundColor Red
