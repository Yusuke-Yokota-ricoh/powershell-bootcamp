#!/usr/bin/env pwsh
# レベル1: 高度なトピックの基本 - 穴埋め問題 ★

Write-Host "=== レベル1: 高度なトピックの基本 ===" -ForegroundColor Green

# ============================================
# 問題1: Try-Catchの基本
# ============================================

Write-Host "`n[問題1] Try-Catch" -ForegroundColor Cyan

# TODO: try-catchブロックを完成させてください
# ヒント: } の後に catch を書いて、エラーメッセージは $_.Exception.Message で取得
try {
    $result = 10 / 0
    Write-Host "結果: $result"
}  # ← ここに catch を書く
    Write-Host "エラー: ???"  # ← ??? をエラーメッセージに置き換える
# ← ここに } を書く


# ============================================
# 問題2: 正規表現マッチング
# ============================================

Write-Host "`n[問題2] 正規表現マッチング" -ForegroundColor Cyan

$email = "test@example.com"

# TODO: -match を使ってメールアドレスの形式をチェック
# ヒント: if ($変数 -match "パターン")
if ($email ??? "^[\w\.-]+@[\w\.-]+\.\w+$") {
    Write-Host "有効なメールアドレス"
}


# ============================================
# 問題3: Measure-Command
# ============================================

Write-Host "`n[問題3] 実行時間の計測" -ForegroundColor Cyan

# TODO: Measure-Commandを使って実行時間を計測
# ヒント: $time = Measure-Command { スクリプトブロック }
$time = ??? {
    1..1000 | ForEach-Object { $_ * 2 }
}

Write-Host "実行時間: $($time.TotalMilliseconds) ms"


# ============================================
# 問題4: 正規表現置換
# ============================================

Write-Host "`n[問題4] 正規表現置換" -ForegroundColor Cyan

$text = "TODO: Task 1, TODO: Task 2"

# TODO: -replace を使って "TODO:" を "DONE:" に置換
# ヒント: $変数 -replace "検索", "置換"
$newText = $text ??? "TODO:", "DONE:"

Write-Host "元: $text"
Write-Host "新: $newText"


Write-Host "`n=== 完了 ===" -ForegroundColor Green
Write-Host "解答例: pwsh exercises/solutions/ch05-advanced-level1.ps1"
