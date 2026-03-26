#!/usr/bin/env pwsh
# レベル2: 高度なトピックのエラー修正 ★★

Write-Host "=== レベル2: エラー修正 ===" -ForegroundColor Yellow

# ============================================
# 問題1: Try-Catchの構文エラー
# ============================================

Write-Host "`n[問題1] Try-Catchの構文" -ForegroundColor Cyan

# このコードにはエラーがあります。修正してください
try
    $result = 10 / 0
catch {
    Write-Host "エラー: $_"
}


# ============================================
# 問題2: 正規表現の演算子エラー
# ============================================

Write-Host "`n[問題2] 正規表現の演算子" -ForegroundColor Cyan

$text = "Version 1.2.3"

# このコードにはエラーがあります。修正してください
# ヒント: 比較演算子ではなく、正規表現用の演算子を使います
if ($text == "\d+\.\d+\.\d+") {
    Write-Host "バージョン番号が見つかりました"
}


# ============================================
# 問題3: Measure-Commandの使い方エラー
# ============================================

Write-Host "`n[問題3] Measure-Commandの使い方" -ForegroundColor Cyan

# このコードにはエラーがあります。修正してください
# ヒント: Measure-Commandにはスクリプトブロックを渡します
$time = Measure-Command 1..100 | ForEach-Object { $_ * 2 }

Write-Host "実行時間: $($time.TotalMilliseconds) ms"


# ============================================
# 問題4: 変数展開の問題
# ============================================

Write-Host "`n[問題4] 変数展開" -ForegroundColor Cyan

$name = "PowerShell"

# このヒア文字列は意図した動作をしません。修正してください
# ヒント: リテラルヒア文字列(@' ... '@)では変数展開されません
$message = @'
Welcome to $name!
This is a test.
'@

Write-Host $message


Write-Host "`n=== 完了 ===" -ForegroundColor Yellow
Write-Host "解答例: pwsh exercises/solutions/ch05-advanced-level2.ps1"
