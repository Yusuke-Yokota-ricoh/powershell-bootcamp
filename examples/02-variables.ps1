#!/usr/bin/env pwsh
# 変数の基本操作

# 変数の定義
$name = "太郎"
$age = 25
$isStudent = $true

# 変数の出力
Write-Host "名前: $name"
Write-Host "年齢: $age"
Write-Host "学生: $isStudent"

# 計算
$birthYear = 2024 - $age
Write-Host "生まれ年: $birthYear"

# 配列
$hobbies = @("読書", "プログラミング", "音楽")
Write-Host "`n趣味:"
foreach ($hobby in $hobbies) {
    Write-Host "  - $hobby"
}
