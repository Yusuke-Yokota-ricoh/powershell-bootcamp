#!/usr/bin/env pwsh
# レベル4: 関数の応用 ★★★★

Write-Host "=== レベル4: 関数の応用 ===" -ForegroundColor Red

# ============================================
# 問題1: 統計情報を返す関数
# ============================================

Write-Host "`n[問題1] 統計情報" -ForegroundColor Cyan

# 配列を受け取り、以下の情報をハッシュテーブルで返す関数 Get-Statistics を作成してください
# - Sum: 合計
# - Average: 平均
# - Min: 最小値
# - Max: 最大値
# - Count: 要素数

# ここに関数を書いてください

$data = @(10, 25, 15, 30, 20, 5)
$stats = Get-Statistics -Numbers $data

Write-Host "統計情報:"
Write-Host "  合計: $($stats.Sum)"
Write-Host "  平均: $($stats.Average)"
Write-Host "  最小: $($stats.Min)"
Write-Host "  最大: $($stats.Max)"
Write-Host "  個数: $($stats.Count)"


# ============================================
# 問題2: フィルタリング関数
# ============================================

Write-Host "`n[問題2] 配列のフィルタリング" -ForegroundColor Cyan

# 配列と閾値を受け取り、閾値より大きい値だけを返す関数 Get-GreaterThan を作成してください

# ここに関数を書いてください

$numbers = @(5, 12, 8, 20, 3, 15)
$filtered = Get-GreaterThan -Numbers $numbers -Threshold 10

Write-Host "元の配列: $numbers"
Write-Host "10より大きい値: $filtered"  # 12 20 15 と表示


# ============================================
# 問題3: 再帰関数 - 階乗
# ============================================

Write-Host "`n[問題3] 階乗の計算" -ForegroundColor Cyan

# 整数nを受け取り、n! (n の階乗) を計算する関数 Get-Factorial を作成してください
# 階乗: 5! = 5 × 4 × 3 × 2 × 1 = 120
# ヒント: 再帰を使うか、ループで計算します

# ここに関数を書いてください

$n = 5
$factorial = Get-Factorial -N $n
Write-Host "${n}! = $factorial"  # 120と表示


# ============================================
# 問題4: 複数の戻り値を持つ関数
# ============================================

Write-Host "`n[問題4] 複数の戻り値" -ForegroundColor Cyan

# 配列を受け取り、偶数と奇数に分けて2つの配列として返す関数 Split-EvenOdd を作成してください
# 戻り値: [偶数の配列, 奇数の配列]

# ここに関数を書いてください

$numbers = @(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
$even, $odd = Split-EvenOdd -Numbers $numbers

Write-Host "元の配列: $numbers"
Write-Host "偶数: $even"
Write-Host "奇数: $odd"


# ============================================
# 問題5: スイッチパラメータ付き関数
# ============================================

Write-Host "`n[問題5] ログ出力関数" -ForegroundColor Cyan

# メッセージを受け取り、ログとして出力する関数 Write-Log を作成してください
# パラメータ:
#   -Message: ログメッセージ（必須）
#   -Level: ログレベル（"Info", "Warning", "Error"、デフォルトは"Info"）
# 出力形式: [レベル] メッセージ
# レベルによって色を変える（Info: White, Warning: Yellow, Error: Red）

# ここに関数を書いてください

Write-Log -Message "処理を開始します"
Write-Log -Message "注意が必要です" -Level "Warning"
Write-Log -Message "エラーが発生しました" -Level "Error"


Write-Host "`n=== 完了 ===" -ForegroundColor Red
Write-Host "解答例: pwsh exercises/solutions/ch02-functions-level4.ps1"
