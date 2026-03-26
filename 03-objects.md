# PowerShell オブジェクト操作

この章で学ぶ内容は、すべてクロスプラットフォーム（Windows/Linux/macOS）で動作します。

## この章で学ぶこと

- ✅ オブジェクトとプロパティ・メソッド
- ✅ パイプライン（`|`）の使い方
- ✅ Where-Object（フィルタリング）
- ✅ Select-Object（プロパティ選択）
- ✅ ForEach-Object、Sort-Object、Group-Object
- ✅ PSCustomObject の作成

所要時間: 約50分

## 1. PowerShellのオブジェクト指向

PowerShellは**オブジェクト指向**のシェルです。他のシェル（bash、zshなど）がテキストを扱うのに対し、PowerShellは**オブジェクト**を扱います。

### オブジェクトとは

オブジェクトは、**データ（プロパティ）** と **操作（メソッド）** をまとめたものです。

```powershell
# 文字列もオブジェクト
$text = "PowerShell"

# プロパティ: データ
$text.Length        # 10

# メソッド: 操作
$text.ToUpper()     # POWERSHELL
$text.Substring(0, 5)  # Power
```

### テキストシェル vs オブジェクトシェル

```bash
# bashの場合（テキスト処理）
ls -l | awk '{print $5}'  # サイズを取り出すのに文字列処理

# PowerShellの場合（オブジェクト処理）
Get-ChildItem | Select-Object -Property Length  # プロパティに直接アクセス
```

## 2. パイプライン

パイプライン（`|`）は、あるコマンドの出力を次のコマンドの入力に渡します。

### 基本的なパイプライン

```powershell
# 1から10までの数字を生成 → 偶数だけ抽出 → 合計
1..10 | Where-Object { $_ % 2 -eq 0 } | Measure-Object -Sum

# 出力:
# Count    : 5
# Sum      : 30
```

### `$_` 変数

パイプライン内では `$_` が**現在の要素**を表します：

```powershell
1, 2, 3, 4, 5 | ForEach-Object { $_ * 2 }
# 出力: 2, 4, 6, 8, 10
```

## 3. プロパティとメソッド

### プロパティの確認

```powershell
# オブジェクトのプロパティを表示
$text = "Hello"
$text | Get-Member -MemberType Property

# Length プロパティ
$text.Length  # 5
```

### メソッドの確認

```powershell
# オブジェクトのメソッドを表示
$text | Get-Member -MemberType Method

# ToUpper メソッド
$text.ToUpper()  # HELLO
```

### 実用例

```powershell
# 日時オブジェクト
$now = Get-Date

# プロパティ
$now.Year       # 2026
$now.Month      # 3
$now.DayOfWeek  # Wednesday

# メソッド
$now.AddDays(7)       # 7日後
$now.ToString("yyyy-MM-dd")  # "2026-03-26"
```

## 4. Select-Object

オブジェクトから特定のプロパティを選択します。

### 基本的な使い方

```powershell
# プロセス情報から名前とIDだけを取得
Get-Process | Select-Object -Property Name, Id -First 5

# 出力例:
# Name          Id
# ----          --
# bash        1234
# pwsh        5678
```

### 計算プロパティ

```powershell
# 配列からカスタムプロパティを作成
$numbers = @(1, 2, 3, 4, 5)
$numbers | Select-Object @{
    Name = "Number"
    Expression = { $_ }
}, @{
    Name = "Square"
    Expression = { $_ * $_ }
}

# 出力:
# Number Square
# ------ ------
#      1      1
#      2      4
#      3      9
#      4     16
#      5     25
```

### よく使うオプション

```powershell
# 最初の3つ
Get-Process | Select-Object -First 3

# 最後の3つ
Get-Process | Select-Object -Last 3

# スキップして取得
Get-Process | Select-Object -Skip 5 -First 3

# 重複を削除
1, 2, 2, 3, 3, 3 | Select-Object -Unique
# 出力: 1, 2, 3
```

## 5. Where-Object

条件に合うオブジェクトだけをフィルタリングします。

### 基本的な使い方

```powershell
# 10より大きい数字だけ
1..20 | Where-Object { $_ -gt 10 }
# 出力: 11, 12, 13, ..., 20

# 偶数だけ
1..10 | Where-Object { $_ % 2 -eq 0 }
# 出力: 2, 4, 6, 8, 10
```

### 簡略構文

```powershell
# 完全版
Get-Process | Where-Object { $_.Name -eq "pwsh" }

# 簡略版
Get-Process | Where-Object Name -eq "pwsh"
```

### 複数条件

```powershell
# AND条件
1..20 | Where-Object { $_ -gt 5 -and $_ -lt 15 }
# 出力: 6, 7, 8, 9, 10, 11, 12, 13, 14

# OR条件
1..10 | Where-Object { $_ -eq 3 -or $_ -eq 7 }
# 出力: 3, 7
```

### 実用例

```powershell
# ファイルサイズが1KB以上のファイルを取得
Get-ChildItem | Where-Object { $_.Length -gt 1KB }

# 名前に"test"を含むファイル
Get-ChildItem | Where-Object { $_.Name -like "*test*" }
```

## 6. ForEach-Object

パイプラインの各要素に対して処理を実行します。

### 基本的な使い方

```powershell
# 各要素を2倍にする
1..5 | ForEach-Object { $_ * 2 }
# 出力: 2, 4, 6, 8, 10

# 各要素に対して複数の処理
1..3 | ForEach-Object {
    Write-Host "処理中: $_"
    $_ * $_ * $_  # 3乗
}
```

### プロパティへのアクセス

```powershell
# 配列の各文字列を大文字に変換
"apple", "banana", "orange" | ForEach-Object { $_.ToUpper() }
# 出力: APPLE, BANANA, ORANGE

# 簡略版
"apple", "banana", "orange" | ForEach-Object ToUpper
```

## 7. Measure-Object

オブジェクトのコレクションを測定します。

### 基本的な測定

```powershell
# 個数を数える
1..10 | Measure-Object

# 出力:
# Count : 10

# 合計、平均、最大、最小
1..10 | Measure-Object -Sum -Average -Maximum -Minimum

# 出力:
# Count    : 10
# Average  : 5.5
# Sum      : 55
# Maximum  : 10
# Minimum  : 1
```

### 文字列の測定

```powershell
# 文字数、単語数、行数
"Hello World" | Measure-Object -Character -Word

# 出力:
# Characters : 11
# Words      : 2
```

### 実用例

```powershell
# ファイルの合計サイズ
Get-ChildItem | Measure-Object -Property Length -Sum

# 配列の統計
$scores = @(85, 92, 78, 95, 88)
$stats = $scores | Measure-Object -Average -Maximum -Minimum
Write-Host "平均: $($stats.Average)"
Write-Host "最高: $($stats.Maximum)"
Write-Host "最低: $($stats.Minimum)"
```

## 8. Sort-Object

オブジェクトをソートします。

### 基本的なソート

```powershell
# 昇順（デフォルト）
5, 2, 8, 1, 9 | Sort-Object
# 出力: 1, 2, 5, 8, 9

# 降順
5, 2, 8, 1, 9 | Sort-Object -Descending
# 出力: 9, 8, 5, 2, 1
```

### プロパティでソート

```powershell
# ファイルをサイズでソート
Get-ChildItem | Sort-Object -Property Length

# 複数のプロパティでソート（第1キー、第2キー）
Get-ChildItem | Sort-Object -Property Extension, Name
```

### カスタムソート

```powershell
# 文字列の長さでソート
"apple", "banana", "kiwi", "strawberry" | Sort-Object -Property Length

# 出力: kiwi, apple, banana, strawberry
```

## 9. Group-Object

オブジェクトをグループ化します。

### 基本的なグループ化

```powershell
# 数値を偶数・奇数でグループ化
1..10 | Group-Object { $_ % 2 }

# 出力:
# Count Name Group
# ----- ---- -----
#     5    1 {1, 3, 5, 7, 9}
#     5    0 {2, 4, 6, 8, 10}
```

### プロパティでグループ化

```powershell
# ファイルを拡張子でグループ化
Get-ChildItem | Group-Object -Property Extension

# 文字列を長さでグループ化
"a", "bb", "ccc", "dd", "e" | Group-Object -Property Length
```

## 10. パイプラインの組み合わせ

### 実用例1: データ分析

```powershell
# 1から100までの数字で:
# - 3の倍数を抽出
# - 各要素を2倍
# - 合計を計算
1..100 |
    Where-Object { $_ % 3 -eq 0 } |
    ForEach-Object { $_ * 2 } |
    Measure-Object -Sum

# Sum: 6600
```

### 実用例2: ファイル処理

```powershell
# カレントディレクトリで:
# - .ps1ファイルだけ抽出
# - 名前でソート
# - 最初の5つ
Get-ChildItem |
    Where-Object { $_.Extension -eq ".ps1" } |
    Sort-Object -Property Name |
    Select-Object -First 5 -Property Name, Length
```

### 実用例3: データ変換

```powershell
# 配列から特定の形式のオブジェクトを作成
$users = @("Taro:25", "Hanako:30", "Jiro:22")

$users | ForEach-Object {
    $parts = $_ -split ":"
    [PSCustomObject]@{
        Name = $parts[0]
        Age = [int]$parts[1]
    }
} | Sort-Object -Property Age

# 出力:
# Name   Age
# ----   ---
# Jiro    22
# Taro    25
# Hanako  30
```

## 11. PSCustomObject

カスタムオブジェクトを作成します。

### 基本的な作成

```powershell
# オブジェクトの作成
$person = [PSCustomObject]@{
    Name = "Taro"
    Age = 25
    City = "Tokyo"
}

# プロパティにアクセス
$person.Name  # Taro
$person.Age   # 25

# すべてのプロパティを表示
$person
```

### オブジェクトの配列

```powershell
# 複数のオブジェクトを作成
$people = @(
    [PSCustomObject]@{ Name = "Taro"; Age = 25 }
    [PSCustomObject]@{ Name = "Hanako"; Age = 30 }
    [PSCustomObject]@{ Name = "Jiro"; Age = 22 }
)

# フィルタリング
$people | Where-Object { $_.Age -ge 25 }

# ソート
$people | Sort-Object -Property Age

# 特定のプロパティだけ
$people | Select-Object -Property Name
```

## 練習問題

この章で学んだ内容を練習しましょう。`exercises/` フォルダに4つのレベルの問題があります：

- **★ レベル1**: [ch03-objects-level1.ps1](exercises/ch03-objects-level1.ps1) - 穴埋め問題
- **★★ レベル2**: [ch03-objects-level2.ps1](exercises/ch03-objects-level2.ps1) - エラー修正
- **★★★ レベル3**: [ch03-objects-level3.ps1](exercises/ch03-objects-level3.ps1) - 実装問題
- **★★★★ レベル4**: [ch03-objects-level4.ps1](exercises/ch03-objects-level4.ps1) - 応用問題

```bash
# サンプルコードを実行
pwsh examples/06-objects.ps1

# 練習問題を開く
code exercises/ch03-objects-level1.ps1

# 解答例を確認
pwsh exercises/solutions/ch03-objects-level1.ps1
```

### 簡単な確認問題

ファイルを開く前に、以下を自分で試してみましょう：

1. 1から20までの数字から、5の倍数だけを抽出してください
2. 配列 `@(3, 1, 4, 1, 5, 9, 2, 6)` をソートして、上位3つを取得してください
3. 文字列の配列から、長さが5文字以上のものだけをフィルタリングしてください
4. 1から10までの合計を `Measure-Object` で計算してください

## この章で学んだこと

✅ **オブジェクト指向**: PowerShellはテキストではなくオブジェクトを扱う
✅ **パイプライン**: `|` で処理をつなげる、`$_` は現在の要素
✅ **Where-Object**: 条件でフィルタリング（`Where-Object { $_ -gt 10 }`）
✅ **Select-Object**: プロパティ選択、最初/最後の要素取得
✅ **ForEach-Object**: 各要素に処理を適用
✅ **Sort-Object**: ソート（`-Descending` で降順）
✅ **Measure-Object**: 合計、平均、最大、最小を計算
✅ **PSCustomObject**: カスタムオブジェクトを作成

パイプラインの威力：
```powershell
1..100 |
    Where-Object { $_ % 3 -eq 0 } |
    ForEach-Object { $_ * 2 } |
    Measure-Object -Sum
```

## 次のステップ

[ファイル操作](04-files.md)に進んでください。

ファイルやディレクトリの操作は、実用的なスクリプト作成の基本です。
ログ管理、バックアップ、データ処理など、様々な場面で使えるスキルを習得しましょう！
