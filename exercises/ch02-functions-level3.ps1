#!/usr/bin/env pwsh
# レベル3: 関数の実装 ★★★

Write-Host "=== レベル3: 関数の実装 ===" -ForegroundColor Magenta

# ============================================
# 問題1: 合計を計算する関数
# ============================================

Write-Host "`n[問題1] 配列の合計" -ForegroundColor Cyan

# 配列を受け取り、すべての要素の合計を返す関数 Get-Sum を作成してください
# ヒント: foreachループで配列を回します

# ここに関数を書いてください

$numbers = @(1, 2, 3, 4, 5)
$total = Get-Sum -Numbers $numbers
Write-Host "合計: $total"  # 15と表示されるべき


# ============================================
# 問題2: 最大値を見つける関数
# ============================================

Write-Host "`n[問題2] 最大値を見つける" -ForegroundColor Cyan

# 配列を受け取り、最大値を返す関数 Get-Maximum を作成してください
# ヒント: 最初の要素を初期値として、順番に比較

# ここに関数を書いてください

$values = @(23, 45, 12, 67, 34)
$max = Get-Maximum -Numbers $values
Write-Host "最大値: $max"  # 67と表示されるべき


# ============================================
# 問題3: 文字列を逆順にする関数
# ============================================

Write-Host "`n[問題3] 文字列の反転" -ForegroundColor Cyan

# 文字列を受け取り、逆順にした文字列を返す関数 Reverse-String を作成してください
# ヒント: .ToCharArray(), [Array]::Reverse(), -join を使います

# ここに関数を書いてください

$text = "PowerShell"
$reversed = Reverse-String -Text $text
Write-Host "元の文字列: $text"
Write-Host "逆順: $reversed"  # llehSrewoPと表示されるべき


# ============================================
# 問題4: パスワード検証関数
# ============================================

Write-Host "`n[問題4] パスワード検証" -ForegroundColor Cyan

# パスワードを受け取り、以下の条件をチェックする関数 Test-Password を作成してください
# - 8文字以上: 合格
# - 8文字未満: 不合格
# 合格ならTrue、不合格ならFalseを返す

# ここに関数を書いてください

$password1 = "short"
$password2 = "LongPassword123"

$result1 = Test-Password -Password $password1
$result2 = Test-Password -Password $password2

Write-Host "「$password1」: $result1"  # Falseと表示
Write-Host "「$password2」: $result2"  # Trueと表示


Write-Host "`n=== 完了 ===" -ForegroundColor Magenta
Write-Host "解答例: pwsh exercises/solutions/ch02-functions-level3.ps1"
