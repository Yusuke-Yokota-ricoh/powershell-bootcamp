#!/usr/bin/env pwsh
# レベル4: 高度なトピックの応用 ★★★★

Write-Host "=== レベル4: 応用問題 ===" -ForegroundColor Red

# ============================================
# 問題1: ログパーサー
# ============================================

Write-Host "`n[問題1] ログパーサー" -ForegroundColor Cyan

# TODO: ログファイルを解析する関数 Parse-Log を実装してください
# 要件:
# - パラメータ: $LogText
# - 正規表現で日時、ログレベル、メッセージを抽出
# - PSCustomObjectの配列として返す
# - Try-Catchでエラーハンドリング
#
# ログ形式: YYYY-MM-DD HH:MM:SS LEVEL: Message

$sampleLog = @"
2026-03-26 10:15:23 ERROR: Database connection failed
2026-03-26 10:16:45 INFO: Retry attempt 1
2026-03-26 10:17:12 ERROR: Timeout after 30s
2026-03-26 10:18:00 INFO: Successfully connected
2026-03-26 10:19:33 WARNING: High memory usage
"@

# ここに関数を実装してください

$parsedLogs = Parse-Log -LogText $sampleLog
Write-Host "解析結果:"
$parsedLogs | Format-Table


# ============================================
# 問題2: リトライロジック
# ============================================

Write-Host "`n[問題2] リトライロジック" -ForegroundColor Cyan

# TODO: リトライ機能付きの関数 Invoke-WithRetry を実装してください
# 要件:
# - パラメータ: $ScriptBlock, $MaxRetries (default: 3), $DelaySeconds (default: 1)
# - Try-Catchで例外をキャッチ
# - 失敗したら指定回数までリトライ
# - 各リトライの間に待機時間を入れる
# - すべて失敗したら最後のエラーをスロー

# ここに関数を実装してください

# テスト: ランダムに失敗する処理
$attempt = 0
$result = Invoke-WithRetry -ScriptBlock {
    $script:attempt++
    Write-Host "  試行 $script:attempt"
    if ((Get-Random -Minimum 1 -Maximum 10) -gt 7) {
        return "成功！"
    } else {
        throw "失敗"
    }
} -MaxRetries 5 -DelaySeconds 1

Write-Host "結果: $result"


# ============================================
# 問題3: データバリデーター
# ============================================

Write-Host "`n[問題3] データバリデーター" -ForegroundColor Cyan

# TODO: バリデーション関数 Test-Data を実装してください
# 要件:
# - パラメータ: $Data (PSCustomObject)
# - 以下をチェック:
#   1. Emailが有効な形式か（正規表現）
#   2. Ageが0-150の範囲か
#   3. Usernameが3-20文字か
# - 検証結果をハッシュテーブルで返す
#   @{ IsValid = $true/$false; Errors = @("error1", "error2") }

# ここに関数を実装してください

# テストデータ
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


# ============================================
# 問題4: パフォーマンス分析ツール
# ============================================

Write-Host "`n[問題4] パフォーマンス分析ツール" -ForegroundColor Cyan

# TODO: コマンドのパフォーマンスを分析する関数 Measure-Performance を実装してください
# 要件:
# - パラメータ: $ScriptBlock, $Iterations (default: 10)
# - 指定回数だけスクリプトブロックを実行
# - 各実行時間を記録
# - 統計情報を返す:
#   - Average (平均)
#   - Minimum (最小)
#   - Maximum (最大)
#   - TotalTime (合計)

# ここに関数を実装してください

# テスト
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


# ============================================
# 問題5: 設定ファイルの管理
# ============================================

Write-Host "`n[問題5] 設定ファイルの管理" -ForegroundColor Cyan

# TODO: JSON設定ファイルを扱うモジュールを作成してください
# 関数:
# 1. Get-Config -Path <file> -Key <key>
#    - JSONファイルから設定を読み込み、指定キーの値を返す
#    - エラーハンドリングあり
# 2. Set-Config -Path <file> -Key <key> -Value <value>
#    - JSONファイルに設定を書き込む
#    - ファイルが存在しない場合は作成

$configFile = Join-Path $HOME "test_config.json"

# ここに関数を実装してください

# テスト
Set-Config -Path $configFile -Key "ServerUrl" -Value "https://example.com"
Set-Config -Path $configFile -Key "Timeout" -Value 30

$serverUrl = Get-Config -Path $configFile -Key "ServerUrl"
$timeout = Get-Config -Path $configFile -Key "Timeout"

Write-Host "ServerUrl: $serverUrl"
Write-Host "Timeout: $timeout"

# クリーンアップ
Remove-Item $configFile -ErrorAction SilentlyContinue


Write-Host "`n=== 完了 ===" -ForegroundColor Red
Write-Host "解答例: pwsh exercises/solutions/ch05-advanced-level4.ps1"
