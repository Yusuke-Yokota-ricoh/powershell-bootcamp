#!/usr/bin/env pwsh
# レベル1: 高度なトピックの基本 - 穴埋め問題 ★ 【解答例】

Write-Host "=== レベル1: 高度なトピックの基本 ===" -ForegroundColor Green

# 問題1: Try-Catchの基本
Write-Host "`n[問題1] Try-Catch" -ForegroundColor Cyan

try {
    $result = 10 / 0
    Write-Host "結果: $result"
} catch {
    Write-Host "エラー: $($_.Exception.Message)"
}


# 問題2: 正規表現マッチング
Write-Host "`n[問題2] 正規表現マッチング" -ForegroundColor Cyan

$email = "test@example.com"

if ($email -match "^[\w\.-]+@[\w\.-]+\.\w+$") {
    Write-Host "有効なメールアドレス"
}


# 問題3: Measure-Command
Write-Host "`n[問題3] 実行時間の計測" -ForegroundColor Cyan

$time = Measure-Command {
    1..1000 | ForEach-Object { $_ * 2 }
}

Write-Host "実行時間: $($time.TotalMilliseconds) ms"


# 問題4: 正規表現置換
Write-Host "`n[問題4] 正規表現置換" -ForegroundColor Cyan

$text = "TODO: Task 1, TODO: Task 2"
$newText = $text -replace "TODO:", "DONE:"

Write-Host "元: $text"
Write-Host "新: $newText"


Write-Host "`n=== 完了 ===" -ForegroundColor Green
