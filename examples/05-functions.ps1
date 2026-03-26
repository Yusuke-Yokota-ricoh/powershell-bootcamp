#!/usr/bin/env pwsh
# 関数の基本例

Write-Host "=== 関数の基本 ===" -ForegroundColor Cyan

# 1. シンプルな関数
function Say-Hello {
    Write-Host "Hello, World!"
}

Write-Host "`n[例1] シンプルな関数"
Say-Hello


# 2. パラメータを持つ関数
function Greet {
    param(
        $Name
    )
    Write-Host "Hello, $Name!"
}

Write-Host "`n[例2] パラメータを持つ関数"
Greet -Name "Taro"
Greet -Name "Hanako"


# 3. デフォルト値
function Welcome {
    param(
        $Name = "Guest"
    )
    Write-Host "Welcome, $Name!"
}

Write-Host "`n[例3] デフォルト値"
Welcome
Welcome -Name "Taro"


# 4. 複数のパラメータ
function Introduce {
    param(
        $Name,
        $Age,
        $City = "Tokyo"
    )
    Write-Host "私は$Name、${Age}歳、${City}在住です。"
}

Write-Host "`n[例4] 複数のパラメータ"
Introduce -Name "太郎" -Age 25
Introduce -Name "花子" -Age 30 -City "Osaka"


# 5. 戻り値
function Add-Numbers {
    param(
        [int]$A,
        [int]$B
    )
    return $A + $B
}

Write-Host "`n[例5] 戻り値"
$result = Add-Numbers -A 10 -B 20
Write-Host "10 + 20 = $result"


# 6. 配列を返す関数
function Get-Even-Numbers {
    param(
        [int]$Max
    )

    $evenNumbers = @()
    for ($i = 0; $i -le $Max; $i += 2) {
        $evenNumbers += $i
    }

    return $evenNumbers
}

Write-Host "`n[例6] 配列を返す"
$evens = Get-Even-Numbers -Max 10
Write-Host "偶数: $evens"


# 7. スイッチパラメータ
function Show-Message {
    param(
        [string]$Message,
        [switch]$Important
    )

    if ($Important) {
        Write-Host "【重要】$Message" -ForegroundColor Red
    } else {
        Write-Host $Message
    }
}

Write-Host "`n[例7] スイッチパラメータ"
Show-Message -Message "通常のメッセージ"
Show-Message -Message "重要なメッセージ" -Important


Write-Host "`n=== 完了 ===" -ForegroundColor Cyan
