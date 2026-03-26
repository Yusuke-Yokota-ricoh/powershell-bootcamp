#!/usr/bin/env pwsh
# レベル4: 高度なトピックの応用 ★★★★ 【解答例】

Write-Host "=== レベル4: 応用問題 ===" -ForegroundColor Red

# 問題1: ログパーサー
Write-Host "`n[問題1] ログパーサー" -ForegroundColor Cyan

function Parse-Log {
    param([string]$LogText)

    try {
        $lines = $LogText -split "`n"
        $results = @()

        foreach ($line in $lines) {
            if ($line -match "^(\d{4}-\d{2}-\d{2}) (\d{2}:\d{2}:\d{2}) (\w+):\s+(.+)") {
                $results += [PSCustomObject]@{
                    Date = $Matches[1]
                    Time = $Matches[2]
                    Level = $Matches[3]
                    Message = $Matches[4]
                }
            }
        }

        return $results
    } catch {
        Write-Error "ログ解析エラー: $_"
        return @()
    }
}

$sampleLog = @"
2026-03-26 10:15:23 ERROR: Database connection failed
2026-03-26 10:16:45 INFO: Retry attempt 1
2026-03-26 10:17:12 ERROR: Timeout after 30s
2026-03-26 10:18:00 INFO: Successfully connected
2026-03-26 10:19:33 WARNING: High memory usage
"@

$parsedLogs = Parse-Log -LogText $sampleLog
Write-Host "解析結果:"
$parsedLogs | Format-Table


# 問題2: リトライロジック
Write-Host "`n[問題2] リトライロジック" -ForegroundColor Cyan

function Invoke-WithRetry {
    param(
        [scriptblock]$ScriptBlock,
        [int]$MaxRetries = 3,
        [int]$DelaySeconds = 1
    )

    $attempt = 0
    $lastError = $null

    while ($attempt -lt $MaxRetries) {
        $attempt++
        try {
            return & $ScriptBlock
        } catch {
            $lastError = $_
            if ($attempt -lt $MaxRetries) {
                Write-Host "  失敗 (試行 $attempt/$MaxRetries)、${DelaySeconds}秒後にリトライ..." -ForegroundColor Yellow
                Start-Sleep -Seconds $DelaySeconds
            }
        }
    }

    throw "最大リトライ回数($MaxRetries)を超えました: $lastError"
}

$attempt = 0
try {
    $result = Invoke-WithRetry -ScriptBlock {
        $script:attempt++
        Write-Host "  試行 $script:attempt"
        if ((Get-Random -Minimum 1 -Maximum 10) -gt 6) {
            return "成功！"
        } else {
            throw "失敗"
        }
    } -MaxRetries 5 -DelaySeconds 1

    Write-Host "結果: $result" -ForegroundColor Green
} catch {
    Write-Host "最終的に失敗: $_" -ForegroundColor Red
}


# 問題3: データバリデーター
Write-Host "`n[問題3] データバリデーター" -ForegroundColor Cyan

function Test-Data {
    param([PSCustomObject]$Data)

    $errors = @()

    # Emailチェック
    if ($Data.Email -notmatch "^[\w\.-]+@[\w\.-]+\.\w+$") {
        $errors += "無効なメールアドレス"
    }

    # Ageチェック
    if ($Data.Age -lt 0 -or $Data.Age -gt 150) {
        $errors += "年齢は0-150の範囲である必要があります"
    }

    # Usernameチェック
    if ($Data.Username.Length -lt 3 -or $Data.Username.Length -gt 20) {
        $errors += "ユーザー名は3-20文字である必要があります"
    }

    return @{
        IsValid = ($errors.Count -eq 0)
        Errors = $errors
    }
}

$testData = @(
    [PSCustomObject]@{ Email = "user@example.com"; Age = 25; Username = "john" }
    [PSCustomObject]@{ Email = "invalid-email"; Age = 200; Username = "ab" }
    [PSCustomObject]@{ Email = "test@test.com"; Age = 30; Username = "validuser123" }
)

foreach ($data in $testData) {
    $result = Test-Data -Data $data
    Write-Host "`nテスト: $($data.Email)"
    Write-Host "  有効: $($result.IsValid)"
    if ($result.Errors) {
        Write-Host "  エラー:"
        $result.Errors | ForEach-Object { Write-Host "    - $_" }
    }
}


# 問題4: パフォーマンス分析ツール
Write-Host "`n[問題4] パフォーマンス分析ツール" -ForegroundColor Cyan

function Measure-Performance {
    param(
        [scriptblock]$ScriptBlock,
        [int]$Iterations = 10
    )

    $times = @()

    for ($i = 0; $i -lt $Iterations; $i++) {
        $time = Measure-Command { & $ScriptBlock }
        $times += $time.TotalMilliseconds
    }

    return [PSCustomObject]@{
        Average = [math]::Round(($times | Measure-Object -Average).Average, 2)
        Minimum = [math]::Round(($times | Measure-Object -Minimum).Minimum, 2)
        Maximum = [math]::Round(($times | Measure-Object -Maximum).Maximum, 2)
        TotalTime = [math]::Round(($times | Measure-Object -Sum).Sum, 2)
    }
}

Write-Host "`nテスト1: 軽い処理"
$stats1 = Measure-Performance -ScriptBlock {
    1..100 | ForEach-Object { $_ * 2 }
} -Iterations 10

Write-Host "  平均: $($stats1.Average) ms"
Write-Host "  最小: $($stats1.Minimum) ms"
Write-Host "  最大: $($stats1.Maximum) ms"

Write-Host "`nテスト2: 重い処理"
$stats2 = Measure-Performance -ScriptBlock {
    1..1000 | Where-Object { $_ % 2 -eq 0 }
} -Iterations 5

Write-Host "  平均: $($stats2.Average) ms"
Write-Host "  最小: $($stats2.Minimum) ms"
Write-Host "  最大: $($stats2.Maximum) ms"


# 問題5: 設定ファイルの管理
Write-Host "`n[問題5] 設定ファイルの管理" -ForegroundColor Cyan

function Get-Config {
    param(
        [string]$Path,
        [string]$Key
    )

    try {
        $config = Get-Content $Path -Raw | ConvertFrom-Json
        return $config.$Key
    } catch {
        Write-Error "設定の読み込みエラー: $_"
        return $null
    }
}

function Set-Config {
    param(
        [string]$Path,
        [string]$Key,
        $Value
    )

    try {
        if (Test-Path $Path) {
            $config = Get-Content $Path -Raw | ConvertFrom-Json
        } else {
            $config = [PSCustomObject]@{}
        }

        $config | Add-Member -NotePropertyName $Key -NotePropertyValue $Value -Force

        $config | ConvertTo-Json | Set-Content $Path
    } catch {
        Write-Error "設定の書き込みエラー: $_"
    }
}

$configFile = Join-Path $HOME "test_config.json"

Set-Config -Path $configFile -Key "ServerUrl" -Value "https://example.com"
Set-Config -Path $configFile -Key "Timeout" -Value 30

$serverUrl = Get-Config -Path $configFile -Key "ServerUrl"
$timeout = Get-Config -Path $configFile -Key "Timeout"

Write-Host "ServerUrl: $serverUrl"
Write-Host "Timeout: $timeout"

Remove-Item $configFile -ErrorAction SilentlyContinue


Write-Host "`n=== 完了 ===" -ForegroundColor Red
