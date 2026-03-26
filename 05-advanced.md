# PowerShell 高度なトピック

この章で学ぶ内容は、すべてクロスプラットフォーム（Windows/Linux/macOS）で動作します。

## この章で学ぶこと

- ✅ エラーハンドリング（Try-Catch-Finally）
- ✅ 正規表現（マッチング、置換）
- ✅ モジュールの作成と使用
- ✅ デバッグ（Write-Debug、Write-Verbose）
- ✅ パフォーマンス最適化
- ✅ 並列処理とプロファイルスクリプト

所要時間: 約70分

## 1. エラーハンドリング

### Try-Catch-Finally

エラーが発生しても処理を継続できるようにします。

```powershell
# 基本的なTry-Catch
try {
    $result = 10 / 0  # エラーが発生
    Write-Host "結果: $result"
} catch {
    Write-Host "エラーが発生しました: $($_.Exception.Message)"
}
# 出力: エラーが発生しました: Attempted to divide by zero.
```

### Catchブロックの種類

```powershell
try {
    # ファイル操作
    Get-Content "存在しないファイル.txt"
} catch [System.IO.FileNotFoundException] {
    Write-Host "ファイルが見つかりません"
} catch [System.UnauthorizedAccessException] {
    Write-Host "アクセスが拒否されました"
} catch {
    Write-Host "その他のエラー: $_"
}
```

### Finally（必ず実行される処理）

```powershell
$file = $null
try {
    $file = [System.IO.File]::OpenRead("test.txt")
    # ファイル操作
} catch {
    Write-Host "エラー: $_"
} finally {
    # エラーの有無に関わらず実行される
    if ($file) {
        $file.Close()
        Write-Host "ファイルをクローズしました"
    }
}
```

### ErrorActionPreference

エラーの扱い方を制御します。

```powershell
# エラーで停止（デフォルト）
$ErrorActionPreference = "Stop"

# エラーを無視
$ErrorActionPreference = "SilentlyContinue"

# 警告として表示
$ErrorActionPreference = "Continue"

# コマンドごとに指定
Get-Content "file.txt" -ErrorAction SilentlyContinue
```

## 2. 正規表現

### マッチング（-match）

```powershell
# 基本的なマッチング
$text = "PowerShell 7.6.0"
if ($text -match "PowerShell") {
    Write-Host "マッチしました"
}

# バージョン番号を抽出
if ($text -match "(\d+\.\d+\.\d+)") {
    Write-Host "バージョン: $($Matches[1])"
    # 出力: バージョン: 7.6.0
}
```

### パターンの例

```powershell
# メールアドレス
$email = "user@example.com"
if ($email -match "^[\w\.-]+@[\w\.-]+\.\w+$") {
    Write-Host "有効なメールアドレス"
}

# 電話番号（日本）
$phone = "090-1234-5678"
if ($phone -match "^\d{3}-\d{4}-\d{4}$") {
    Write-Host "有効な電話番号"
}

# IPアドレス
$ip = "192.168.1.1"
if ($ip -match "^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}$") {
    Write-Host "IPアドレス形式"
}
```

### Replace（置換）

```powershell
# 基本的な置換
$text = "Hello World"
$newText = $text -replace "World", "PowerShell"
# 結果: Hello PowerShell

# 正規表現で置換（シングルクォートで$をエスケープ不要に）
$text = 'Price: $100'
$newText = $text -replace '\$(\d+)', '¥$1'
# 結果: Price: ¥100

# 大文字小文字を区別しない
$text = "HELLO world"
$newText = $text -replace "(?i)hello", "Hi"
# 結果: Hi world
```

### Select-Stringと正規表現

```powershell
# ファイルから正規表現でマッチング
Get-ChildItem -Filter "*.log" |
    Select-String -Pattern "ERROR|WARN" |
    Select-Object -Property Filename, LineNumber, Line

# 複数のパターン
$patterns = @("TODO", "FIXME", "HACK")
Get-ChildItem -Filter "*.ps1" -Recurse |
    Select-String -Pattern ($patterns -join "|")
```

## 3. モジュール

### 組み込みモジュールの使用

```powershell
# 利用可能なモジュールを確認
Get-Module -ListAvailable

# モジュールのインポート
Import-Module -Name Microsoft.PowerShell.Archive

# モジュール内のコマンドを確認
Get-Command -Module Microsoft.PowerShell.Archive
```

### 独自モジュールの作成

```powershell
# MyModule.psm1 という名前でファイルを作成

# 関数を定義
function Get-Greeting {
    param([string]$Name = "World")
    return "Hello, $Name!"
}

function Get-Timestamp {
    return Get-Date -Format "yyyy-MM-dd HH:mm:ss"
}

# エクスポートする関数を指定
Export-ModuleMember -Function Get-Greeting, Get-Timestamp
```

### モジュールの使用

```powershell
# モジュールをインポート
Import-Module ./MyModule.psm1

# 関数を使用
Get-Greeting -Name "PowerShell"
Get-Timestamp
```

### モジュールのベストプラクティス

```powershell
# マニフェストファイル（.psd1）の作成
New-ModuleManifest -Path MyModule.psd1 `
    -RootModule MyModule.psm1 `
    -Author "Your Name" `
    -Description "My PowerShell Module" `
    -ModuleVersion "1.0.0"
```

## 4. スクリプトのデバッグ

### Write-Debug

```powershell
function Calculate {
    param([int]$A, [int]$B)

    Write-Debug "A = $A, B = $B"

    $result = $A + $B

    Write-Debug "Result = $result"

    return $result
}

# デバッグメッセージを表示
$DebugPreference = "Continue"
Calculate -A 10 -B 20
```

### Write-Verbose

```powershell
function Process-Data {
    [CmdletBinding()]
    param([string]$Data)

    Write-Verbose "データ処理を開始: $Data"

    # 処理...
    Start-Sleep -Seconds 1

    Write-Verbose "データ処理が完了しました"
}

# -Verboseフラグで詳細表示
Process-Data -Data "test" -Verbose
```

### Set-PSBreakpoint（ブレークポイント）

```powershell
# 特定の行でブレークポイントを設定
Set-PSBreakpoint -Script myscript.ps1 -Line 10

# 変数の変更時にブレーク
Set-PSBreakpoint -Variable myVar -Mode Write

# ブレークポイントの確認
Get-PSBreakpoint

# ブレークポイントの削除
Remove-PSBreakpoint -Id 1
```

## 5. パフォーマンス最適化

### Measure-Command（実行時間の計測）

```powershell
# コマンドの実行時間を計測
$time = Measure-Command {
    1..1000 | ForEach-Object { $_ * 2 }
}
Write-Host "実行時間: $($time.TotalMilliseconds) ms"
```

### パイプラインの最適化

```powershell
# ❌ 遅い（ForEach-Object）
$result = 1..10000 | ForEach-Object { $_ * 2 }

# ✅ 速い（foreach文）
$result = foreach ($i in 1..10000) { $i * 2 }

# ✅ さらに速い（配列演算）
$result = (1..10000) * 2
```

### StringBuilder（文字列の連結）

```powershell
# ❌ 遅い（+ 演算子）
$result = ""
1..1000 | ForEach-Object {
    $result += "Line $_`n"
}

# ✅ 速い（配列 + Join）
$lines = 1..1000 | ForEach-Object { "Line $_" }
$result = $lines -join "`n"

# ✅ さらに速い（StringBuilder）
$sb = [System.Text.StringBuilder]::new()
1..1000 | ForEach-Object {
    $sb.AppendLine("Line $_") | Out-Null
}
$result = $sb.ToString()
```

## 6. スクリプトの引数とパラメータ

### パラメータブロック

```powershell
# myscript.ps1
param(
    [Parameter(Mandatory=$true)]
    [string]$Name,

    [Parameter(Mandatory=$false)]
    [int]$Age = 0,

    [ValidateSet("Info", "Warning", "Error")]
    [string]$LogLevel = "Info",

    [switch]$Verbose
)

Write-Host "Name: $Name"
Write-Host "Age: $Age"
Write-Host "LogLevel: $LogLevel"

if ($Verbose) {
    Write-Host "Verbose mode is ON"
}
```

### 実行例

```bash
# スクリプトの実行
pwsh myscript.ps1 -Name "Taro" -Age 25 -LogLevel "Warning" -Verbose
```

### バリデーション

```powershell
param(
    # 範囲チェック
    [ValidateRange(1, 100)]
    [int]$Percentage,

    # 長さチェック
    [ValidateLength(1, 50)]
    [string]$Username,

    # パターンマッチ
    [ValidatePattern("^\d{3}-\d{4}$")]
    [string]$PostalCode,

    # カスタム検証
    [ValidateScript({ Test-Path $_ })]
    [string]$FilePath
)
```

## 7. 並列処理

### ForEach-Object -Parallel（PowerShell 7+）

```powershell
# 並列処理
1..10 | ForEach-Object -Parallel {
    Write-Host "Processing $_"
    Start-Sleep -Seconds 1
} -ThrottleLimit 3  # 最大3つ並列

# 通常の処理と比較
Measure-Command {
    1..10 | ForEach-Object {
        Start-Sleep -Seconds 1
    }
}
# 約10秒

Measure-Command {
    1..10 | ForEach-Object -Parallel {
        Start-Sleep -Seconds 1
    } -ThrottleLimit 5
}
# 約2秒（5つずつ並列）
```

### 並列処理の注意点

```powershell
# ❌ スコープの問題
$counter = 0
1..10 | ForEach-Object -Parallel {
    $counter++  # 各スレッドで独立した変数
}
Write-Host $counter  # 0（更新されない）

# ✅ $using: を使う
$counter = 0
$results = 1..10 | ForEach-Object -Parallel {
    $using:counter  # 外側の変数を参照（読み込みのみ）
    $_
}
```

## 8. プロファイルスクリプト

### プロファイルの場所

```powershell
# プロファイルのパスを確認
$PROFILE

# プロファイルの種類
$PROFILE.CurrentUserCurrentHost     # 現在のユーザー、現在のホスト
$PROFILE.CurrentUserAllHosts        # 現在のユーザー、すべてのホスト
$PROFILE.AllUsersCurrentHost        # すべてのユーザー、現在のホスト
$PROFILE.AllUsersAllHosts           # すべてのユーザー、すべてのホスト
```

### プロファイルの作成

```powershell
# プロファイルが存在しない場合は作成
if (!(Test-Path $PROFILE)) {
    New-Item -Path $PROFILE -ItemType File -Force
}

# プロファイルを編集
code $PROFILE
```

### プロファイルの例

```powershell
# Microsoft.PowerShell_profile.ps1

# エイリアスの設定
Set-Alias -Name ll -Value Get-ChildItem

# カスタム関数
function prompt {
    $path = (Get-Location).Path
    "$path> "
}

# 環境変数
$env:MY_VAR = "custom value"

# 起動メッセージ
Write-Host "Welcome to PowerShell!" -ForegroundColor Cyan
```

## 9. ドットソーシング

### スクリプトの読み込み

```powershell
# functions.ps1
function Get-MyData {
    return "Data from functions.ps1"
}

# メインスクリプト
# ドットソーシングで読み込む
. ./functions.ps1

# 関数が使えるようになる
Get-MyData
```

### 設定ファイルの読み込み

```powershell
# config.ps1
$Config = @{
    ServerUrl = "https://example.com"
    Timeout = 30
    ApiKey = "secret-key"
}

# メインスクリプト
. ./config.ps1
Write-Host "Server: $($Config.ServerUrl)"
```

## 10. ヒア文字列

### 複数行の文字列

```powershell
# 通常のヒア文字列（変数展開あり）
$name = "Taro"
$message = @"
Hello, $name!
This is a multi-line string.
It preserves formatting.
"@

# リテラルヒア文字列（変数展開なし）
$code = @'
function Test {
    Write-Host "Hello, $name"
}
'@
```

### HTMLの生成

```powershell
$title = "レポート"
$date = Get-Date -Format "yyyy-MM-dd"

$html = @"
<!DOCTYPE html>
<html>
<head>
    <title>$title</title>
</head>
<body>
    <h1>$title</h1>
    <p>作成日: $date</p>
</body>
</html>
"@

Set-Content -Path "report.html" -Value $html
```

## 練習問題

この章で学んだ内容を練習しましょう。`exercises/` フォルダに4つのレベルの問題があります：

- **★ レベル1**: [ch05-advanced-level1.ps1](exercises/ch05-advanced-level1.ps1) - 穴埋め問題
- **★★ レベル2**: [ch05-advanced-level2.ps1](exercises/ch05-advanced-level2.ps1) - エラー修正
- **★★★ レベル3**: [ch05-advanced-level3.ps1](exercises/ch05-advanced-level3.ps1) - 実装問題
- **★★★★ レベル4**: [ch05-advanced-level4.ps1](exercises/ch05-advanced-level4.ps1) - 応用問題

```bash
# サンプルコードを実行
pwsh examples/08-advanced.ps1

# 練習問題を開く
code exercises/ch05-advanced-level1.ps1

# 解答例を確認
pwsh exercises/solutions/ch05-advanced-level1.ps1
```

### 簡単な確認問題

ファイルを開く前に、以下を自分で試してみましょう：

1. Try-Catchを使って、ゼロ除算エラーをキャッチしてください
2. 正規表現を使って、文字列からメールアドレスを抽出してください
3. Measure-Commandを使って、ループの実行時間を計測してください
4. 簡単な関数を作成して、モジュールとしてエクスポートしてください

## この章で学んだこと

✅ **Try-Catch-Finally**: エラーハンドリングの基本
✅ **正規表現**: `-match`（マッチング）、`-replace`（置換）、`$Matches`
✅ **モジュール**: `Import-Module`、独自モジュールの作成（`.psm1`）
✅ **デバッグ**: `Write-Debug`、`Write-Verbose`、`Set-PSBreakpoint`
✅ **パフォーマンス**: `Measure-Command`、`foreach` vs `ForEach-Object`
✅ **並列処理**: `ForEach-Object -Parallel`（PowerShell 7+）
✅ **プロファイル**: 起動時に実行される設定（`$PROFILE`）
✅ **ヒア文字列**: 複数行の文字列（`@" ... "@`）

パフォーマンスのコツ：
- ❌ `1..10000 | ForEach-Object { ... }` → ✅ `foreach ($i in 1..10000) { ... }`
- ❌ 文字列を `+=` で連結 → ✅ 配列を `-join` で結合
- ✅ 大量データは並列処理（`-Parallel`）を検討

正規表現の例：
- メールアドレス: `^[\w\.-]+@[\w\.-]+\.\w+$`
- 電話番号: `^\d{3}-\d{4}-\d{4}$`
- バージョン: `(\d+\.\d+\.\d+)`

## まとめ

🎉 **おめでとうございます！** PowerShellの基本から高度なトピックまでをカバーしました。

### 学習した内容

1. **基本構文**（30分） - 変数、制御構造、演算子
2. **関数**（40分） - パラメータ、スコープ、戻り値
3. **オブジェクト**（50分） - パイプライン、フィルタリング、ソート
4. **ファイル操作**（60分） - 読み書き、検索、バックアップ
5. **高度なトピック**（70分） - エラー処理、正規表現、モジュール、最適化

**合計学習時間: 約4時間** ✨

### 次のステップ

- **実践**: 実際の業務で自動化スクリプトを書いてみましょう
- **コミュニティ**: [PowerShell GitHub](https://github.com/PowerShell/PowerShell)
- **ドキュメント**: [公式ドキュメント](https://learn.microsoft.com/powershell/)
- **ギャラリー**: [PowerShell Gallery](https://www.powershellgallery.com/)でモジュールを探す

### よく使うコマンドレット一覧

| カテゴリ | コマンドレット |
|---------|--------------|
| 基本 | `Write-Host`, `Get-Help`, `Get-Command` |
| オブジェクト | `Where-Object`, `Select-Object`, `ForEach-Object`, `Sort-Object` |
| ファイル | `Get-ChildItem`, `Get-Content`, `Set-Content`, `Copy-Item` |
| システム | `Get-Process`, `Get-Service`, `Start-Process` |
| 計測 | `Measure-Object`, `Measure-Command` |

PowerShellを使いこなして、効率的な自動化を実現しましょう！ 🚀
