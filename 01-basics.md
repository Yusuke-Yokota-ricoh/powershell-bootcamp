# PowerShell 基本構文

この章で学ぶ内容は、すべてクロスプラットフォーム（Windows/Linux/macOS）で動作します。

## この章で学ぶこと

- ✅ 変数の定義と使い方
- ✅ データ型（文字列、数値、配列、ハッシュテーブル）
- ✅ 演算子（算術、比較、論理）
- ✅ 制御構造（if、switch、for、foreach、while）
- ✅ 文字列操作

所要時間: 約30分

## 1. Hello World

```powershell
Write-Host "Hello, World!"
# 出力: Hello, World!
```

**今すぐ試す**: PowerShellを起動して、上のコードを入力してみましょう！

```bash
# PowerShellを起動
pwsh

# コマンドを入力
Write-Host "Hello, World!"
```

## 2. 変数

PowerShellの変数は `$` で始まります。

```powershell
# 変数の定義
$name = "Taro"
$age = 25
$isStudent = $true

# 変数の出力
Write-Host "Name: $name"
# 出力: Name: Taro

Write-Host "Age: $age"
# 出力: Age: 25
```

### 変数の命名規則

- `$` で始める
- 大文字小文字を区別しない（`$Name` と `$name` は同じ）
- 英数字とアンダースコアが使用可能

## 3. データ型

PowerShellは動的型付けですが、主なデータ型は以下の通り：

```powershell
# 文字列 (String)
$text = "Hello"

# 整数 (Int)
$number = 42

# 浮動小数点数 (Double)
$decimal = 3.14

# ブール値 (Boolean)
$flag = $true  # または $false

# 配列 (Array)
$array = @(1, 2, 3, 4, 5)
$fruits = @("apple", "banana", "orange")

# 配列へのアクセス（インデックスは0から始まる）
$fruits[0]      # apple
$fruits[1]      # banana
$fruits.Length  # 3 (要素数)

# ハッシュテーブル (Hashtable)
$person = @{
    Name = "Taro"
    Age = 25
    City = "Tokyo"
}

# ハッシュテーブルへのアクセス
$person.Name        # Taro
$person["Age"]      # 25
$person.Keys        # すべてのキーを取得
$person.Values      # すべての値を取得
```

### 型の確認

```powershell
$number = 42
$number.GetType().Name  # Int32

$text = "Hello"
$text.GetType().Name    # String
```

## 4. 演算子

### 算術演算子

```powershell
$a = 10
$b = 3

$a + $b   # 13 (加算)
$a - $b   # 7  (減算)
$a * $b   # 30 (乗算)
$a / $b   # 3.333... (除算)
$a % $b   # 1  (剰余)
```

### 比較演算子

PowerShellの比較演算子は独特です：

```powershell
$x = 10
$y = 5

$x -eq $y   # False (等しい、equal)
$x -ne $y   # True  (等しくない、not equal)
$x -gt $y   # True  (より大きい、greater than)
$x -ge $y   # True  (以上、greater or equal)
$x -lt $y   # False (より小さい、less than)
$x -le $y   # False (以下、less or equal)
```

**重要**: 他の言語とは違い、`==`, `>`, `<` などは使いません！

| 他の言語 | PowerShell |
|---------|-----------|
| `==`    | `-eq`     |
| `!=`    | `-ne`     |
| `>`     | `-gt`     |
| `>=`    | `-ge`     |
| `<`     | `-lt`     |
| `<=`    | `-le`     |

### 論理演算子

```powershell
$a = $true
$b = $false

$a -and $b  # False (AND)
$a -or $b   # True  (OR)
-not $a     # False (NOT)
!$a         # False (NOT - 別の書き方)
```

## 5. 文字列操作

```powershell
# 文字列の連結
$firstName = "Taro"
$lastName = "Yamada"
$fullName = $firstName + " " + $lastName
# 結果: "Taro Yamada"

# 文字列補間（変数を文字列に埋め込む）
$message = "Hello, my name is $firstName"
# 結果: "Hello, my name is Taro"

# 変数名が曖昧な場合は {} を使う
$count = 5
Write-Host "I have $count apples"     # OK
Write-Host "I have ${count}apples"    # OK（変数と文字がくっつく場合）
Write-Host "I have $countapples"      # NG（$countapplesという変数を探してしまう）

# 長さを取得
$text = "PowerShell"
$text.Length  # 10

# 大文字・小文字変換
$text.ToUpper()  # POWERSHELL
$text.ToLower()  # powershell

# 部分文字列
$text.Substring(0, 5)  # Power
```

## 6. 制御構造

### If文

```powershell
$age = 20

if ($age -ge 20) {
    Write-Host "成人です"
} elseif ($age -ge 13) {
    Write-Host "未成年です"
} else {
    Write-Host "子供です"
}
```

### Switch文

```powershell
$day = "Monday"

switch ($day) {
    "Monday"    { Write-Host "月曜日" }
    "Tuesday"   { Write-Host "火曜日" }
    "Wednesday" { Write-Host "水曜日" }
    default     { Write-Host "その他の曜日" }
}
```

### For ループ

```powershell
# 基本的なforループ
for ($i = 0; $i -lt 5; $i++) {
    Write-Host "Count: $i"
}
# 出力:
# Count: 0
# Count: 1
# Count: 2
# Count: 3
# Count: 4
```

### ForEach ループ

```powershell
# 配列の各要素を処理
$fruits = @("apple", "banana", "orange")

foreach ($fruit in $fruits) {
    Write-Host "Fruit: $fruit"
}
```

### While ループ

```powershell
$count = 0

while ($count -lt 5) {
    Write-Host "Count: $count"
    $count++
}
```

## 7. コメント

```powershell
# 単一行コメント

<#
複数行コメント
このように書きます
#>
```

## 8. よくある間違い

### 変数に `$` をつけ忘れる
```powershell
# ❌ 間違い
name = "Taro"

# ✅ 正しい
$name = "Taro"
```

### 他の言語の比較演算子を使う
```powershell
# ❌ 間違い
if ($age > 20) { ... }
if ($age == 20) { ... }

# ✅ 正しい
if ($age -gt 20) { ... }
if ($age -eq 20) { ... }
```

### 配列変数に `$` をつけ忘れる
```powershell
# ❌ 間違い
Write-Host fruits[0]

# ✅ 正しい
Write-Host $fruits[0]
```

### 文字列補間で変数が曖昧
```powershell
# ❌ 間違い（$countapplesという変数を探してしまう）
Write-Host "$countapples"

# ✅ 正しい
Write-Host "${count}apples"
```

## 練習問題

この章で学んだ内容を練習しましょう。`exercises/` フォルダに4つのレベルの問題があります：

- **★ レベル1**: [ch01-basics-level1.ps1](exercises/ch01-basics-level1.ps1) - 穴埋め問題
- **★★ レベル2**: [ch01-basics-level2.ps1](exercises/ch01-basics-level2.ps1) - エラー修正
- **★★★ レベル3**: [ch01-basics-level3.ps1](exercises/ch01-basics-level3.ps1) - 実装問題
- **★★★★ レベル4**: [ch01-basics-level4.ps1](exercises/ch01-basics-level4.ps1) - 応用問題

```bash
# 練習問題を開く
code exercises/ch01-basics-level1.ps1

# 解答例を確認
pwsh exercises/solutions/ch01-basics-level1.ps1
```

### 簡単な確認問題

ファイルを開く前に、以下を自分で試してみましょう：

1. 自分の名前と年齢を変数に格納し、出力してください
2. 1から10までの数字を出力するループを書いてください
3. 配列に好きな果物を3つ入れて、それぞれを出力してください

## この章で学んだこと

✅ **変数**: `$name = "値"` で定義、変数名は `$` で始まる
✅ **データ型**: 文字列、数値、配列（`@()`）、ハッシュテーブル（`@{}`）
✅ **演算子**: `-eq`, `-ne`, `-gt`, `-lt` など（`==`, `>` は使わない！）
✅ **制御構造**: `if`, `switch`, `for`, `foreach`, `while`
✅ **文字列操作**: 補間（`$変数`）、長さ（`.Length`）、大文字小文字変換

よくある間違い：
- ❌ `name = "値"` → ✅ `$name = "値"`
- ❌ `if ($age > 20)` → ✅ `if ($age -gt 20)`
- ❌ `$fruits[0]` を `fruits[0]` と書く

## 次のステップ

[関数とスクリプト](02-functions.md)に進んでください。
