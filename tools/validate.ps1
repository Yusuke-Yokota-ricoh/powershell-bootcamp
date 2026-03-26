#!/usr/bin/env pwsh
# 練習問題の自動テスト・採点スクリプト

param(
    [string]$Chapter = "",
    [int]$Level = 0,
    [switch]$All
)

Write-Host "=== PowerShell 練習問題 自動テストツール ===" -ForegroundColor Cyan
Write-Host ""

# 作業ディレクトリの設定
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$rootDir = Split-Path -Parent $scriptDir
$exercisesDir = Join-Path $rootDir "exercises"
$solutionsDir = Join-Path $exercisesDir "solutions"

# テスト結果を格納
$results = @()

# テスト実行関数
function Test-Exercise {
    param(
        [string]$FilePath,
        [string]$Name
    )

    Write-Host "テスト中: $Name" -ForegroundColor Yellow

    try {
        # スクリプトを実行
        $output = & pwsh -NoProfile -NonInteractive -File $FilePath 2>&1
        $exitCode = $LASTEXITCODE

        if ($exitCode -eq 0) {
            Write-Host "  ✓ 実行成功" -ForegroundColor Green
            return @{
                Name = $Name
                Status = "成功"
                ExitCode = $exitCode
                Output = $output
            }
        } else {
            Write-Host "  ✗ 実行失敗（終了コード: $exitCode）" -ForegroundColor Red
            return @{
                Name = $Name
                Status = "失敗"
                ExitCode = $exitCode
                Output = $output
                Error = "スクリプトがエラーで終了しました"
            }
        }
    } catch {
        Write-Host "  ✗ エラー発生" -ForegroundColor Red
        return @{
            Name = $Name
            Status = "エラー"
            Error = $_.Exception.Message
        }
    }
}

# 特定のファイルをテスト
function Test-Specific {
    param(
        [string]$Chapter,
        [int]$Level
    )

    $chapterNum = $Chapter -replace "[^0-9]", ""
    if ($chapterNum -eq "") {
        Write-Host "エラー: 有効な章番号を指定してください（例: ch01, 1）" -ForegroundColor Red
        return
    }

    # 章番号を2桁にフォーマット
    $chapterNum = "{0:D2}" -f [int]$chapterNum

    $fileName = "ch${chapterNum}-*-level${Level}.ps1"
    $files = Get-ChildItem -Path $solutionsDir -Filter $fileName

    if ($files.Count -eq 0) {
        Write-Host "エラー: ファイルが見つかりません: $fileName" -ForegroundColor Red
        return
    }

    foreach ($file in $files) {
        $result = Test-Exercise -FilePath $file.FullName -Name $file.Name
        $script:results += $result
        Write-Host ""
    }
}

# すべてのファイルをテスト
function Test-All {
    Write-Host "すべての解答例をテストします..." -ForegroundColor Cyan
    Write-Host ""

    $files = Get-ChildItem -Path $solutionsDir -Filter "*.ps1" | Sort-Object Name

    foreach ($file in $files) {
        $result = Test-Exercise -FilePath $file.FullName -Name $file.Name
        $script:results += $result
        Write-Host ""
    }
}

# 使い方を表示
function Show-Usage {
    Write-Host "使い方:" -ForegroundColor Cyan
    Write-Host "  pwsh tools/validate.ps1 -All                    # すべてテスト"
    Write-Host "  pwsh tools/validate.ps1 -Chapter ch01 -Level 1  # 特定の問題をテスト"
    Write-Host "  pwsh tools/validate.ps1 -Chapter 2 -Level 3     # 第2章レベル3をテスト"
    Write-Host ""
    Write-Host "例:" -ForegroundColor Cyan
    Write-Host "  pwsh tools/validate.ps1 -All"
    Write-Host "  pwsh tools/validate.ps1 -Chapter ch01 -Level 1"
    Write-Host "  pwsh tools/validate.ps1 -Chapter 3 -Level 2"
    Write-Host ""
}

# メイン処理
if ($All) {
    Test-All
} elseif ($Chapter -ne "" -and $Level -gt 0) {
    Test-Specific -Chapter $Chapter -Level $Level
} else {
    Show-Usage
    exit 1
}

# 結果サマリー
Write-Host "=== テスト結果サマリー ===" -ForegroundColor Cyan
Write-Host ""

$successCount = ($results | Where-Object { $_.Status -eq "成功" }).Count
$failCount = ($results | Where-Object { $_.Status -ne "成功" }).Count
$totalCount = $results.Count

Write-Host "合計: $totalCount 件" -ForegroundColor White
Write-Host "成功: $successCount 件" -ForegroundColor Green
Write-Host "失敗: $failCount 件" -ForegroundColor Red
Write-Host ""

# 失敗したテストの詳細
if ($failCount -gt 0) {
    Write-Host "=== 失敗した問題 ===" -ForegroundColor Red
    Write-Host ""

    foreach ($result in $results) {
        if ($result.Status -ne "成功") {
            Write-Host "[$($result.Name)]" -ForegroundColor Yellow
            if ($result.Error) {
                Write-Host "  エラー: $($result.Error)" -ForegroundColor Red
            }
            if ($result.ExitCode) {
                Write-Host "  終了コード: $($result.ExitCode)" -ForegroundColor Red
            }
            Write-Host ""
        }
    }
}

# 合格判定
$passRate = if ($totalCount -gt 0) { ($successCount / $totalCount) * 100 } else { 0 }

Write-Host "=== 合格判定 ===" -ForegroundColor Cyan
if ($passRate -eq 100) {
    Write-Host "🎉 完璧です！すべてのテストに合格しました！" -ForegroundColor Green
} elseif ($passRate -ge 80) {
    Write-Host "✓ 良好です！ほとんどのテストに合格しました。" -ForegroundColor Green
} elseif ($passRate -ge 60) {
    Write-Host "△ もう少しです。失敗した問題を見直しましょう。" -ForegroundColor Yellow
} else {
    Write-Host "✗ 頑張りましょう！基本から復習することをおすすめします。" -ForegroundColor Red
}

Write-Host "合格率: $([math]::Round($passRate, 1))%" -ForegroundColor White
Write-Host ""

# 終了コード
if ($failCount -eq 0) {
    exit 0
} else {
    exit 1
}
