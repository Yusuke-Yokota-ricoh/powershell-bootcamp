# PowerShell 関数とスクリプト

この章で学ぶ内容は、すべてクロスプラットフォーム（Windows/Linux/macOS）で動作します。

## この章で学ぶこと

- ✅ 関数の定義と呼び出し
- ✅ パラメータ（必須、オプション、型指定）
- ✅ 戻り値と暗黙的な出力
- ✅ スコープ（ローカル、グローバル、スクリプト）
- ✅ スクリプトファイルの作成と実行

所要時間: 約40分

## 1. 関数の基本

関数は、再利用可能なコードのまとまりです。

```powershell
# 基本的な関数
function Say-Hello {
    Write-Host "Hello, World!"
}

# 関数の呼び出し
Say-Hello
# 出力: Hello, World!
```

### 関数の命名規則

PowerShellでは「動詞-名詞」形式が推奨されます：
- `Get-User`, `Set-Config`, `New-File`, `Remove-Item`
- 動詞は承認済みの動詞を使う（`Get-Verb`で確認可能）

```powershell
# ✅ 良い例
function Get-UserInfo { ... }
function Set-Config { ... }

# ❌ 悪い例
function UserInfo { ... }
function config_set { ... }
```

## 2. パラメータ

### 基本的なパラメータ

```powershell
function Say-Hello {
    param(
        $Name
    )
    Write-Host "Hello, $Name!"
}

Say-Hello -Name "Taro"
# 出力: Hello, Taro!

# パラメータ名を省略することもできる
Say-Hello "Hanako"
# 出力: Hello, Hanako!
```

### 複数のパラメータ

```powershell
function Introduce {
    param(
        $Name,
        $Age
    )
    Write-Host "私は$Name、${Age}歳です。"
}

Introduce -Name "Taro" -Age 25
# 出力: 私はTaro、25歳です。
```

### デフォルト値

```powershell
function Greet {
    param(
        $Name = "Guest",
        $Message = "Welcome"
    )
    Write-Host "$Message, $Name!"
}

Greet
# 出力: Welcome, Guest!

Greet -Name "Taro"
# 出力: Welcome, Taro!

Greet -Name "Hanako" -Message "Hello"
# 出力: Hello, Hanako!
```

### 型指定

```powershell
function Add-Numbers {
    param(
        [int]$A,
        [int]$B
    )
    return $A + $B
}

$result = Add-Numbers -A 10 -B 20
Write-Host "結果: $result"
# 出力: 結果: 30
```

### 必須パラメータ

```powershell
function Show-UserInfo {
    param(
        [Parameter(Mandatory=$true)]
        [string]$Name,

        [int]$Age = 0
    )
    Write-Host "名前: $Name"
    Write-Host "年齢: $Age"
}

# $Nameは必須なので、省略するとプロンプトが表示される
Show-UserInfo -Name "Taro" -Age 25
```

## 3. 戻り値

### return文

```powershell
function Get-Square {
    param([int]$Number)
    return $Number * $Number
}

$result = Get-Square -Number 5
Write-Host $result
# 出力: 25
```

### 暗黙的な戻り値（重要）

PowerShellでは、`return`を書かなくても、関数内で**出力されたすべての値**が自動的に戻り値になります：

```powershell
function Get-Numbers {
    1      # これが出力される
    2      # これも出力される
    3      # これも出力される
}

$numbers = Get-Numbers
Write-Host $numbers
# 出力: 1 2 3 （配列として返される）
```

**注意**: `Write-Host` は画面に表示するだけで、戻り値には**なりません**：

```powershell
function Get-Value {
    Write-Host "この値は戻り値にならない"
    42  # これが戻り値になる
}

$result = Get-Value
# 画面: "この値は戻り値にならない"
Write-Host "結果: $result"
# 出力: 結果: 42
```

### 複数の戻り値

```powershell
function Get-MinMax {
    param([array]$Numbers)

    $min = ($Numbers | Measure-Object -Minimum).Minimum
    $max = ($Numbers | Measure-Object -Maximum).Maximum

    return $min, $max
}

$result = Get-MinMax -Numbers @(5, 2, 8, 1, 9)
Write-Host "最小値: $($result[0])"
# 出力: 最小値: 1
Write-Host "最大値: $($result[1])"
# 出力: 最大値: 9
```

## 4. スコープ

変数のスコープは、その変数がアクセスできる範囲を示します。

### ローカルスコープ

```powershell
function Test-Scope {
    $localVar = "関数内の変数"
    Write-Host $localVar
}

Test-Scope
# 出力: 関数内の変数

# Write-Host $localVar  # エラー！関数外からはアクセスできない
```

### グローバルスコープ

```powershell
$global:GlobalVar = "グローバル変数"

function Show-GlobalVar {
    Write-Host $global:GlobalVar
}

Show-GlobalVar
# 出力: グローバル変数
```

### スクリプトスコープ

```powershell
# スクリプト全体で共有される変数
$script:ScriptVar = "スクリプト変数"

function Set-ScriptVar {
    $script:ScriptVar = "変更されました"
}

function Get-ScriptVar {
    Write-Host $script:ScriptVar
}

Get-ScriptVar
# 出力: スクリプト変数

Set-ScriptVar
Get-ScriptVar
# 出力: 変更されました
```

## 5. スクリプトファイル

### スクリプトの作成

スクリプトは `.ps1` 拡張子のファイルです：

```powershell
# myscript.ps1
param(
    $Name = "World"
)

Write-Host "Hello, $Name!"
```

### スクリプトの実行

```bash
# 絶対パスまたは相対パスで実行
pwsh /path/to/myscript.ps1

# カレントディレクトリから実行
pwsh ./myscript.ps1

# パラメータを渡す
pwsh ./myscript.ps1 -Name "Taro"
```

### シェバン（Shebang）

Linux/macOSでは、スクリプトの先頭にシェバンを書くと直接実行できます：

```powershell
#!/usr/bin/env pwsh
# myscript.ps1

Write-Host "Hello from script!"
```

```bash
# 実行権限を付与
chmod +x myscript.ps1

# 直接実行
./myscript.ps1
```

## 6. 高度なパラメータ

### パラメータセット

```powershell
function Get-Data {
    param(
        [Parameter(ParameterSetName="ByName")]
        [string]$Name,

        [Parameter(ParameterSetName="ById")]
        [int]$Id
    )

    if ($PSCmdlet.ParameterSetName -eq "ByName") {
        Write-Host "名前で検索: $Name"
    } else {
        Write-Host "IDで検索: $Id"
    }
}

Get-Data -Name "Taro"
# 出力: 名前で検索: Taro

Get-Data -Id 123
# 出力: IDで検索: 123
```

### スイッチパラメータ

```powershell
function Write-Log {
    param(
        [string]$Message,
        [switch]$Verbose
    )

    if ($Verbose) {
        Write-Host "[VERBOSE] $Message" -ForegroundColor Yellow
    } else {
        Write-Host $Message
    }
}

Write-Log -Message "処理を開始します"
# 出力: 処理を開始します

Write-Log -Message "詳細情報" -Verbose
# 出力: [VERBOSE] 詳細情報
```

### パイプライン入力

```powershell
function Convert-ToUpper {
    param(
        [Parameter(ValueFromPipeline=$true)]
        [string]$Text
    )

    process {
        $Text.ToUpper()
    }
}

"hello", "world" | Convert-ToUpper
# 出力:
# HELLO
# WORLD
```

## 7. ベストプラクティス

### 1つの関数は1つのことをする

```powershell
# ✅ 良い例
function Get-UserName {
    param([int]$UserId)
    # ユーザー名を取得する処理
}

function Format-UserName {
    param([string]$Name)
    # 名前をフォーマットする処理
}

# ❌ 悪い例
function Get-AndFormatUserName {
    # 複数のことをしている
}
```

### 明確な名前をつける

```powershell
# ✅ 良い例
function Get-ActiveUsers { ... }

# ❌ 悪い例
function DoStuff { ... }
function Process { ... }
```

### エラーハンドリング

```powershell
function Divide-Numbers {
    param(
        [int]$Numerator,
        [int]$Denominator
    )

    if ($Denominator -eq 0) {
        Write-Error "0で割ることはできません"
        return $null
    }

    return $Numerator / $Denominator
}
```

## 練習問題

この章で学んだ内容を練習しましょう。`exercises/` フォルダに4つのレベルの問題があります：

- **★ レベル1**: [ch02-functions-level1.ps1](exercises/ch02-functions-level1.ps1) - 穴埋め問題
- **★★ レベル2**: [ch02-functions-level2.ps1](exercises/ch02-functions-level2.ps1) - エラー修正
- **★★★ レベル3**: [ch02-functions-level3.ps1](exercises/ch02-functions-level3.ps1) - 実装問題
- **★★★★ レベル4**: [ch02-functions-level4.ps1](exercises/ch02-functions-level4.ps1) - 応用問題

```bash
# サンプルコードを実行
pwsh examples/05-functions.ps1

# 練習問題を開く
code exercises/ch02-functions-level1.ps1

# 解答例を確認
pwsh exercises/solutions/ch02-functions-level1.ps1
```

### 簡単な確認問題

ファイルを開く前に、以下を自分で試してみましょう：

1. 2つの数値を受け取り、その合計を返す関数を作成してください
2. 名前と年齢をパラメータとして受け取り、自己紹介文を返す関数を作成してください
3. 配列を受け取り、その平均値を計算する関数を作成してください
4. スイッチパラメータ `-Reverse` を持ち、文字列を逆順にする関数を作成してください

## この章で学んだこと

✅ **関数定義**: `function 動詞-名詞 { ... }` の形式が推奨
✅ **パラメータ**: `param()` ブロックで定義、型指定可能（`[int]$Age`）
✅ **戻り値**: `return` または暗黙的な出力（重要！）
✅ **スコープ**: ローカル、グローバル（`$global:`）、スクリプト（`$script:`）
✅ **スクリプトファイル**: `.ps1` 拡張子、シェバン（`#!/usr/bin/env pwsh`）で直接実行可能

重要なポイント：
- `Write-Host` は戻り値にならない（画面表示のみ）
- 関数内のすべての出力が自動的に戻り値になる
- デフォルト値: `param($Name = "Guest")`
- 必須パラメータ: `[Parameter(Mandatory=$true)]`

## 次のステップ

[オブジェクト操作](03-objects.md)に進んでください。

パイプラインとオブジェクト操作は、PowerShellの最も強力な機能です。
この章で学ぶ内容は、実際のスクリプト作成で頻繁に使います！
