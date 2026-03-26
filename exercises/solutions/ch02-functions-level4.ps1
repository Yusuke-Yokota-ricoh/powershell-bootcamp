#!/usr/bin/env pwsh
# レベル4: 関数の応用 ★★★★ 【解答例】

Write-Host "=== レベル4: 関数の応用 ===" -ForegroundColor Red

# ============================================
# 問題1: 統計情報を返す関数
# ============================================

Write-Host "`n[問題1] 統計情報" -ForegroundColor Cyan

function Get-Statistics {
    param(
        [array]$Numbers
    )

    $sum = 0
    $min = $Numbers[0]
    $max = $Numbers[0]

    foreach ($num in $Numbers) {
        $sum += $num
        if ($num -lt $min) { $min = $num }
        if ($num -gt $max) { $max = $num }
    }

    $average = $sum / $Numbers.Count

    return @{
        Sum = $sum
        Average = $average
        Min = $min
        Max = $max
        Count = $Numbers.Count
    }
}

$data = @(10, 25, 15, 30, 20, 5)
$stats = Get-Statistics -Numbers $data

Write-Host "統計情報:"
Write-Host "  合計: $($stats.Sum)"
Write-Host "  平均: $($stats.Average)"
Write-Host "  最小: $($stats.Min)"
Write-Host "  最大: $($stats.Max)"
Write-Host "  個数: $($stats.Count)"


# ============================================
# 問題2: フィルタリング関数
# ============================================

Write-Host "`n[問題2] 配列のフィルタリング" -ForegroundColor Cyan

function Get-GreaterThan {
    param(
        [array]$Numbers,
        [int]$Threshold
    )

    $result = @()
    foreach ($num in $Numbers) {
        if ($num -gt $Threshold) {
            $result += $num
        }
    }

    return $result
}

$numbers = @(5, 12, 8, 20, 3, 15)
$filtered = Get-GreaterThan -Numbers $numbers -Threshold 10

Write-Host "元の配列: $numbers"
Write-Host "10より大きい値: $filtered"


# ============================================
# 問題3: 再帰関数 - 階乗
# ============================================

Write-Host "`n[問題3] 階乗の計算" -ForegroundColor Cyan

function Get-Factorial {
    param(
        [int]$N
    )

    if ($N -le 1) {
        return 1
    }

    # 再帰的に計算
    return $N * (Get-Factorial -N ($N - 1))
}

# ループを使った別解
function Get-FactorialLoop {
    param(
        [int]$N
    )

    $result = 1
    for ($i = 2; $i -le $N; $i++) {
        $result *= $i
    }

    return $result
}

$n = 5
$factorial = Get-Factorial -N $n
Write-Host "${n}! = $factorial"


# ============================================
# 問題4: 複数の戻り値を持つ関数
# ============================================

Write-Host "`n[問題4] 複数の戻り値" -ForegroundColor Cyan

function Split-EvenOdd {
    param(
        [array]$Numbers
    )

    $even = @()
    $odd = @()

    foreach ($num in $Numbers) {
        if ($num % 2 -eq 0) {
            $even += $num
        } else {
            $odd += $num
        }
    }

    return $even, $odd
}

$numbers = @(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
$even, $odd = Split-EvenOdd -Numbers $numbers

Write-Host "元の配列: $numbers"
Write-Host "偶数: $even"
Write-Host "奇数: $odd"


# ============================================
# 問題5: スイッチパラメータ付き関数
# ============================================

Write-Host "`n[問題5] ログ出力関数" -ForegroundColor Cyan

function Write-Log {
    param(
        [Parameter(Mandatory=$true)]
        [string]$Message,

        [ValidateSet("Info", "Warning", "Error")]
        [string]$Level = "Info"
    )

    $color = switch ($Level) {
        "Info"    { "White" }
        "Warning" { "Yellow" }
        "Error"   { "Red" }
    }

    Write-Host "[$Level] $Message" -ForegroundColor $color
}

Write-Log -Message "処理を開始します"
Write-Log -Message "注意が必要です" -Level "Warning"
Write-Log -Message "エラーが発生しました" -Level "Error"


Write-Host "`n=== 完了 ===" -ForegroundColor Red
