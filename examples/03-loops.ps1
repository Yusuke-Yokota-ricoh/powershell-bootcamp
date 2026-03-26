#!/usr/bin/env pwsh
# ループの例

Write-Host "=== For ループ ==="
for ($i = 1; $i -le 5; $i++) {
    Write-Host "Count: $i"
}

Write-Host "`n=== ForEach ループ ==="
$fruits = @("りんご", "バナナ", "オレンジ")
foreach ($fruit in $fruits) {
    Write-Host "果物: $fruit"
}

Write-Host "`n=== While ループ ==="
$count = 1
while ($count -le 3) {
    Write-Host "Counter: $count"
    $count++
}
