#!/usr/bin/env pwsh
# 条件分岐の例

# If-Else
$age = 25

if ($age -ge 20) {
    Write-Host "成人です"
} else {
    Write-Host "未成年です"
}

# Switch
$day = "月曜日"

Write-Host "`n今日は: $day"
switch ($day) {
    "月曜日" { Write-Host "週の始まり" }
    "金曜日" { Write-Host "もうすぐ週末" }
    "土曜日" { Write-Host "週末！" }
    "日曜日" { Write-Host "週末！" }
    default  { Write-Host "平日" }
}

# 数値の比較
$score = 85

Write-Host "`nスコア: $score"
if ($score -ge 90) {
    Write-Host "評価: A"
} elseif ($score -ge 80) {
    Write-Host "評価: B"
} elseif ($score -ge 70) {
    Write-Host "評価: C"
} else {
    Write-Host "評価: D"
}
