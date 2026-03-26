#!/usr/bin/env pwsh
# レベル4: オブジェクト操作の応用 ★★★★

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

# TODO: 各生徒の平均点を計算して、高い順に表示してください
# 出力形式:
# Name   Average
# ----   -------
# Hanako    90
# Taro      87.5
# Jiro      86.5

Write-Host "生徒別平均点（高い順）:"
# ここにコードを書いてください
# ヒント:
# 1. PSCustomObject に変換
# 2. Group-Object で生徒ごとにグループ化
# 3. 各グループの平均を計算
# 4. Sort-Object で降順ソート


# ============================================
# 問題2: 複雑なフィルタリング
# ============================================

Write-Host "`n[問題2] 複雑なフィルタリング" -ForegroundColor Cyan

# TODO: 1から100までの数字から以下の条件を満たすものを抽出してください
# - 3の倍数 または 5の倍数
# - ただし、15の倍数は除外
# - 結果を昇順で表示

Write-Host "条件を満たす数字:"
# ここにコードを書いてください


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

# TODO: 以下を計算して表示してください
# 1. 最高気温の都市と温度
# 2. 最低気温の都市と温度
# 3. 平均気温
# 4. 25度以上の都市数

Write-Host "気温統計:"
# ここにコードを書いてください


# ============================================
# 問題4: データの集約と変換
# ============================================

Write-Host "`n[問題4] 売上データの集約" -ForegroundColor Cyan

# 売上データ（商品:価格:数量の形式）
$sales = @(
    "Apple:100:5"
    "Banana:50:10"
    "Orange:80:7"
    "Apple:100:3"
    "Banana:50:8"
    "Orange:80:5"
)

# TODO: 商品ごとの売上合計を計算して、売上の多い順に表示してください
# 出力形式:
# Product  TotalSales
# -------  ----------
# Banana       900
# Orange       960
# Apple        800

Write-Host "商品別売上（多い順）:"
# ここにコードを書いてください
# ヒント:
# 1. データをオブジェクトに変換
# 2. 各行の売上（価格×数量）を計算
# 3. 商品ごとにグループ化
# 4. 各グループの売上合計を計算
# 5. 降順ソート


# ============================================
# 問題5: 上位N件の抽出と統計
# ============================================

Write-Host "`n[問題5] 上位N件の統計" -ForegroundColor Cyan

$numbers = 1..100

# TODO: 以下を実装してください
# 1. 7の倍数を抽出
# 2. 上位5件を取得
# 3. その5件の合計と平均を表示

Write-Host "7の倍数の上位5件:"
# ここにコードを書いてください


Write-Host "`n=== 完了 ===" -ForegroundColor Red
Write-Host "解答例: pwsh exercises/solutions/ch03-objects-level4.ps1"
