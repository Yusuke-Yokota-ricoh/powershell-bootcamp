#!/usr/bin/env pwsh
# レベル3: 高度なトピックの実装 ★★★ 【解答例】

Write-Host "=== レベル3: 実装問題 ===" -ForegroundColor Magenta

# 問題1: エラーハンドリング付き関数
Write-Host "`n[問題1] エラーハンドリング付き関数" -ForegroundColor Cyan

function Divide-Numbers {
    param(
        [int]$Numerator,
        [int]$Denominator
    )

    try {
        $result = $Numerator / $Denominator
        return $result
    } catch {
        Write-Host "エラー: $($_.Exception.Message)" -ForegroundColor Red
        return $null
    }
}

Write-Host "10 ÷ 2 = $(Divide-Numbers -Numerator 10 -Denominator 2)"
Write-Host "10 ÷ 0 = $(Divide-Numbers -Numerator 10 -Denominator 0)"


# 問題2: 正規表現でデータ抽出
Write-Host "`n[問題2] 正規表現でデータ抽出" -ForegroundColor Cyan

$log = @"
2026-03-26 10:15:23 ERROR: Connection failed
2026-03-26 10:16:45 INFO: Retry attempt 1
2026-03-26 10:17:12 ERROR: Timeout occurred
2026-03-26 10:18:00 INFO: Connection successful
"@

$log -split "`n" |
    Where-Object { $_ -match "ERROR" } |
    ForEach-Object {
        if ($_ -match "(\d{2}:\d{2}:\d{2})\s+ERROR:\s+(.+)") {
            [PSCustomObject]@{
                Time = $Matches[1]
                Message = $Matches[2]
            }
        }
    } |
    Format-Table


# 問題3: パフォーマンス比較
Write-Host "`n[問題3] パフォーマンス比較" -ForegroundColor Cyan

$data = 1..10000

Write-Host "方法1: Where-Object"
$time1 = Measure-Command {
    $result = $data | Where-Object { $_ % 2 -eq 0 }
}
Write-Host "  実行時間: $($time1.TotalMilliseconds) ms"

Write-Host "`n方法2: foreach + if"
$time2 = Measure-Command {
    $result = foreach ($n in $data) {
        if ($n % 2 -eq 0) { $n }
    }
}
Write-Host "  実行時間: $($time2.TotalMilliseconds) ms"

$speedup = [math]::Round($time1.TotalMilliseconds / $time2.TotalMilliseconds, 2)
Write-Host "`n方法2は方法1より ${speedup}倍 速い"


# 問題4: 簡単なモジュールの作成
Write-Host "`n[問題4] 簡単なモジュール" -ForegroundColor Cyan

$moduleFile = Join-Path $HOME "MyMath.psm1"

$moduleContent = @"
function Add-Numbers {
    param([int]`$A, [int]`$B)
    return `$A + `$B
}

function Multiply-Numbers {
    param([int]`$A, [int]`$B)
    return `$A * `$B
}

Export-ModuleMember -Function Add-Numbers, Multiply-Numbers
"@

Set-Content -Path $moduleFile -Value $moduleContent

Import-Module $moduleFile
Write-Host "5 + 3 = $(Add-Numbers -A 5 -B 3)"
Write-Host "5 × 3 = $(Multiply-Numbers -A 5 -B 3)"

Remove-Module -Name MyMath
Remove-Item $moduleFile


Write-Host "`n=== 完了 ===" -ForegroundColor Magenta
