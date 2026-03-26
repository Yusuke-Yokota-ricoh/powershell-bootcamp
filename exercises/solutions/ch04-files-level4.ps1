#!/usr/bin/env pwsh
# レベル4: ファイル操作の応用 ★★★★ 【解答例】

Write-Host "=== レベル4: 応用問題 ===" -ForegroundColor Red

$testDir = Join-Path $HOME "ps_exercise_level4"
if (Test-Path $testDir) {
    Remove-Item -Path $testDir -Recurse -Force
}
New-Item -Path $testDir -ItemType Directory | Out-Null

Write-Host "作業ディレクトリ: $testDir`n" -ForegroundColor Gray

# 問題1: ログローテーション
Write-Host "[問題1] ログローテーション" -ForegroundColor Cyan

$logFile = Join-Path $testDir "app.log"
$maxSize = 100  # バイト
$maxBackups = 3

function Rotate-Log {
    if ((Test-Path $logFile) -and ((Get-Item $logFile).Length -gt $maxSize)) {
        # 古いバックアップを削除
        for ($i = $maxBackups; $i -gt 1; $i--) {
            $oldBackup = "$logFile.$($i-1)"
            $newBackup = "$logFile.$i"
            if (Test-Path $oldBackup) {
                if (Test-Path $newBackup) {
                    Remove-Item $newBackup -Force
                }
                Move-Item $oldBackup $newBackup
            }
        }
        # 現在のログをバックアップ
        Move-Item $logFile "$logFile.1" -Force
    }
}

# ログを書き込む
1..10 | ForEach-Object {
    Rotate-Log
    Add-Content -Path $logFile -Value "Log entry ${_}: $(Get-Date)"
}

Write-Host "ログファイル:"
Get-ChildItem -Path $testDir -Filter "app.log*" | ForEach-Object {
    Write-Host "  $($_.Name) - $($_.Length) バイト"
}


# 問題2: 古いファイルのクリーンアップ
Write-Host "`n[問題2] 古いファイルのクリーンアップ" -ForegroundColor Cyan

$cleanupDir = Join-Path $testDir "cleanup"
New-Item -Path $cleanupDir -ItemType Directory | Out-Null

1..5 | ForEach-Object {
    $file = Join-Path $cleanupDir "old$_.log"
    New-Item -Path $file -ItemType File | Out-Null
    (Get-Item $file).LastWriteTime = (Get-Date).AddDays(-1 * $_)
}

$cutoffDate = (Get-Date).AddDays(-3)
$oldFiles = Get-ChildItem -Path $cleanupDir |
    Where-Object { $_.LastWriteTime -lt $cutoffDate }

Write-Host "3日以上前のファイル:"
$oldFiles | ForEach-Object {
    $daysOld = [math]::Round(((Get-Date) - $_.LastWriteTime).TotalDays)
    Write-Host "  $($_.Name) (${daysOld}日前)"
}

Write-Host "`n削除しますか？ (y/n): " -NoNewline
$response = Read-Host

if ($response -eq 'y') {
    $oldFiles | Remove-Item -Force
    Write-Host "削除しました" -ForegroundColor Green
} else {
    Write-Host "キャンセルしました" -ForegroundColor Yellow
}


# 問題3: CSVファイルの処理と集計
Write-Host "`n[問題3] CSVファイルの処理" -ForegroundColor Cyan

$csvFile = Join-Path $testDir "sales.csv"
$csvData = @"
Date,Product,Quantity,Price
2026-01-01,Apple,10,100
2026-01-01,Banana,20,50
2026-01-02,Apple,15,100
2026-01-02,Orange,10,80
2026-01-03,Banana,25,50
"@
Set-Content -Path $csvFile -Value $csvData

# CSVを読み込んで集計
$sales = Import-Csv $csvFile

$summary = $sales |
    ForEach-Object {
        [PSCustomObject]@{
            Product = $_.Product
            Sales = [int]$_.Quantity * [int]$_.Price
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

# 結果を表示
Write-Host "商品別売上:"
$summary | Format-Table

# CSVに出力
$outputCsv = Join-Path $testDir "sales_summary.csv"
$summary | Export-Csv -Path $outputCsv -NoTypeInformation
Write-Host "結果を保存: $outputCsv"


# 問題4: ディレクトリの同期
Write-Host "`n[問題4] ディレクトリの同期" -ForegroundColor Cyan

$sourceDir = Join-Path $testDir "source"
$targetDir = Join-Path $testDir "target"
New-Item -Path $sourceDir -ItemType Directory | Out-Null
New-Item -Path $targetDir -ItemType Directory | Out-Null

1..5 | ForEach-Object {
    Set-Content -Path (Join-Path $sourceDir "file$_.txt") -Value "Content $_"
}

Set-Content -Path (Join-Path $targetDir "file1.txt") -Value "Old Content"
Set-Content -Path (Join-Path $targetDir "old_file.txt") -Value "To be deleted"

$copiedCount = 0
$deletedCount = 0

# ソースのファイルをすべてコピー
Get-ChildItem -Path $sourceDir | ForEach-Object {
    Copy-Item -Path $_.FullName -Destination $targetDir -Force
    $copiedCount++
}

# ターゲットにあってソースにないファイルを削除
$sourceFiles = Get-ChildItem -Path $sourceDir | Select-Object -ExpandProperty Name
Get-ChildItem -Path $targetDir | ForEach-Object {
    if ($sourceFiles -notcontains $_.Name) {
        Remove-Item -Path $_.FullName -Force
        $deletedCount++
    }
}

Write-Host "同期完了:"
Write-Host "  コピー: $copiedCount ファイル"
Write-Host "  削除: $deletedCount ファイル"


# 問題5: テキストファイルの一括置換
Write-Host "`n[問題5] テキストファイルの一括置換" -ForegroundColor Cyan

$replaceDir = Join-Path $testDir "replace"
New-Item -Path $replaceDir -ItemType Directory | Out-Null

1..3 | ForEach-Object {
    $content = @"
TODO: Implement feature $_
This is a test file.
TODO: Add error handling
"@
    Set-Content -Path (Join-Path $replaceDir "task$_.txt") -Value $content
}

$totalReplacements = 0

Get-ChildItem -Path $replaceDir -Filter "*.txt" | ForEach-Object {
    $content = Get-Content -Path $_.FullName -Raw
    $originalContent = $content

    $content = $content -replace "TODO:", "DONE:"

    if ($content -ne $originalContent) {
        Set-Content -Path $_.FullName -Value $content
        $replacements = ($originalContent | Select-String -Pattern "TODO:" -AllMatches).Matches.Count
        Write-Host "$($_.Name): $replacements 箇所を置換"
        $totalReplacements += $replacements
    }
}

Write-Host "`n合計 $totalReplacements 箇所を置換しました"


Write-Host "`n=== 完了 ===" -ForegroundColor Red
Write-Host "`n作業ディレクトリ: $testDir" -ForegroundColor Gray
