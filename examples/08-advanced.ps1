#!/usr/bin/env pwsh
# 高度なトピックの例

Write-Host "=== PowerShell 高度なトピック ===" -ForegroundColor Cyan

# ============================================
# 例1: エラーハンドリング
# ============================================

Write-Host "`n[例1] エラーハンドリング" -ForegroundColor Green

try {
    Write-Host "10 ÷ 2 = $( 10 / 2 )"
    Write-Host "10 ÷ 0 = $( 10 / 0 )"  # エラー
    Write-Host "この行は実行されません"
} catch {
    Write-Host "エラーをキャッチ: $($_.Exception.Message)" -ForegroundColor Red
} finally {
    Write-Host "Finallyブロックは必ず実行されます"
}


# ============================================
# 例2: 正規表現マッチング
# ============================================

Write-Host "`n[例2] 正規表現マッチング" -ForegroundColor Green

$text = "PowerShell 7.6.0"
if ($text -match "PowerShell (\d+\.\d+\.\d+)") {
    Write-Host "マッチ: $($Matches[0])"
    Write-Host "バージョン: $($Matches[1])"
}

# メールアドレスの検証
$email = "user@example.com"
if ($email -match "^[\w\.-]+@[\w\.-]+\.\w+$") {
    Write-Host "`n'$email' は有効なメールアドレス"
}


# ============================================
# 例3: 正規表現置換
# ============================================

Write-Host "`n[例3] 正規表現置換" -ForegroundColor Green

$text = 'Price: $100, Discount: $20'
$result = $text -replace '\$(\d+)', '¥$1'
Write-Host "元の文字列: $text"
Write-Host "置換後: $result"


# ============================================
# 例4: 実行時間の計測
# ============================================

Write-Host "`n[例4] 実行時間の計測" -ForegroundColor Green

Write-Host "ForEach-Object:"
$time1 = Measure-Command {
    $result = 1..1000 | ForEach-Object { $_ * 2 }
}
Write-Host "  実行時間: $($time1.TotalMilliseconds) ms"

Write-Host "`nforeach文:"
$time2 = Measure-Command {
    $result = foreach ($i in 1..1000) { $i * 2 }
}
Write-Host "  実行時間: $($time2.TotalMilliseconds) ms"

$speedup = [math]::Round($time1.TotalMilliseconds / $time2.TotalMilliseconds, 2)
Write-Host "`nforeach文は ${speedup}倍 速い"


# ============================================
# 例5: Write-DebugとWrite-Verbose
# ============================================

Write-Host "`n[例5] デバッグと詳細出力" -ForegroundColor Green

function Calculate {
    [CmdletBinding()]
    param([int]$A, [int]$B)

    Write-Verbose "計算開始: $A + $B"
    $result = $A + $B
    Write-Verbose "計算完了: 結果 = $result"

    return $result
}

Write-Host "通常の実行:"
Calculate -A 10 -B 20

Write-Host "`n-Verbose付きの実行:"
Calculate -A 10 -B 20 -Verbose


# ============================================
# 例6: パラメータの検証
# ============================================

Write-Host "`n[例6] パラメータの検証" -ForegroundColor Green

function Set-Percentage {
    param(
        [ValidateRange(0, 100)]
        [int]$Value
    )
    Write-Host "パーセンテージ: $Value%"
}

try {
    Set-Percentage -Value 75  # OK
    Set-Percentage -Value 150  # エラー
} catch {
    Write-Host "検証エラー: $($_.Exception.Message)" -ForegroundColor Red
}


# ============================================
# 例7: ヒア文字列
# ============================================

Write-Host "`n[例7] ヒア文字列" -ForegroundColor Green

$name = "PowerShell"
$message = @"
こんにちは、$name へようこそ！

複数行の文字列を
簡単に書くことができます。
"@

Write-Host $message


# ============================================
# 例8: ドットソーシング（デモ）
# ============================================

Write-Host "`n[例8] ドットソーシング" -ForegroundColor Green

# 一時的な関数ファイルを作成
$tempFile = Join-Path $HOME "temp_functions.ps1"
@"
function Get-Greeting {
    param([string]`$Name = "World")
    return "Hello, `$Name!"
}
"@ | Set-Content -Path $tempFile

# ドットソーシングで読み込み
. $tempFile

# 関数を使用
Write-Host (Get-Greeting -Name "PowerShell")

# クリーンアップ
Remove-Item $tempFile


# ============================================
# 例9: エラーアクションの制御
# ============================================

Write-Host "`n[例9] エラーアクションの制御" -ForegroundColor Green

Write-Host "通常（エラーを表示）:"
Get-Content "存在しないファイル.txt" -ErrorAction SilentlyContinue
Write-Host "エラーは抑制されました"

Write-Host "`nエラーを変数に格納:"
Get-Content "存在しないファイル.txt" -ErrorAction SilentlyContinue -ErrorVariable myError
if ($myError) {
    Write-Host "エラーが発生: $($myError[0].Exception.Message)" -ForegroundColor Yellow
}


# ============================================
# 例10: パイプライン vs foreach（パフォーマンス）
# ============================================

Write-Host "`n[例10] パフォーマンス比較" -ForegroundColor Green

$data = 1..5000

Write-Host "方法1: パイプライン + Where-Object"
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

Write-Host "`n方法2は方法1より $([math]::Round($time1.TotalMilliseconds / $time2.TotalMilliseconds, 1))倍 速い"


Write-Host "`n=== 完了 ===" -ForegroundColor Cyan
