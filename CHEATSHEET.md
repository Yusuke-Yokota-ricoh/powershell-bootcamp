# PowerShell チートシート

すぐに参照できる1ページリファレンス。印刷して手元に置いておくと便利です。

## 基本構文

### 変数
```powershell
$name = "値"              # 変数定義
$global:var = "値"        # グローバル変数
$script:var = "値"        # スクリプト変数
```

### データ型
```powershell
[int]$num = 42           # 整数
[string]$text = "文字列"  # 文字列
[bool]$flag = $true      # ブール値
@(1, 2, 3)              # 配列
@{ key = "value" }      # ハッシュテーブル
```

## 演算子

### 比較演算子（重要！）
| 演算子 | 意味 | 他の言語 |
|--------|------|----------|
| `-eq`  | 等しい | `==` |
| `-ne`  | 等しくない | `!=` |
| `-gt`  | より大きい | `>` |
| `-ge`  | 以上 | `>=` |
| `-lt`  | より小さい | `<` |
| `-le`  | 以下 | `<=` |
| `-like` | パターンマッチ | - |
| `-match` | 正規表現マッチ | - |

### 論理演算子
```powershell
-and    # AND
-or     # OR
-not    # NOT
!       # NOT（別の書き方）
```

## 制御構造

### If文
```powershell
if ($条件) {
    # 処理
} elseif ($条件2) {
    # 処理
} else {
    # 処理
}
```

### Switch文
```powershell
switch ($変数) {
    "値1" { 処理 }
    "値2" { 処理 }
    default { 処理 }
}
```

### For/ForEach/While
```powershell
for ($i = 0; $i -lt 10; $i++) { }
foreach ($item in $collection) { }
while ($条件) { }
```

## パイプライン

### 基本パイプライン
```powershell
コマンド1 | コマンド2 | コマンド3
$_  # パイプライン内の現在の要素
```

### よく使うパイプライン操作
```powershell
# フィルタリング
| Where-Object { $_ -gt 10 }
| Where-Object Name -eq "test"

# プロパティ選択
| Select-Object Name, Size
| Select-Object -First 5
| Select-Object -Last 3

# ソート
| Sort-Object Name
| Sort-Object -Property Size -Descending

# 各要素に処理
| ForEach-Object { $_ * 2 }
| ForEach-Object { $_.ToUpper() }

# 統計
| Measure-Object -Sum -Average
| Measure-Object -Property Length -Maximum
```

## 関数

### 基本的な関数
```powershell
function 動詞-名詞 {
    param(
        [Parameter(Mandatory=$true)]
        [型]$パラメータ名,

        [型]$オプション = "デフォルト値",

        [switch]$スイッチ
    )

    # 処理
    return $結果
}
```

### よく使う動詞
- `Get-` (取得), `Set-` (設定), `New-` (作成), `Remove-` (削除)
- `Test-` (テスト), `Write-` (書き込み), `Read-` (読み込み)

## ファイル操作

### 基本コマンド
```powershell
# 一覧取得
Get-ChildItem                    # ls
Get-ChildItem -Recurse          # 再帰的
Get-ChildItem -Filter "*.ps1"   # フィルタ

# 作成
New-Item "file.txt" -ItemType File
New-Item "dir" -ItemType Directory

# 読み書き
Get-Content "file.txt"          # 読み込み
Set-Content "file.txt" "内容"   # 上書き
Add-Content "file.txt" "追加"   # 追記

# 操作
Copy-Item "src" "dest"          # コピー
Move-Item "old" "new"           # 移動/リネーム
Remove-Item "file.txt"          # 削除
Test-Path "file.txt"            # 存在確認
```

### パス操作（クロスプラットフォーム）
```powershell
Join-Path $HOME "Documents"     # パス結合
Split-Path $path -Parent        # 親ディレクトリ
Split-Path $path -Leaf          # ファイル名
Resolve-Path "."                # 絶対パス化
$HOME                           # ホームディレクトリ
```

## エラーハンドリング

```powershell
try {
    # 処理
} catch {
    Write-Host "エラー: $($_.Exception.Message)"
} finally {
    # 必ず実行される処理
}
```

## 正規表現

### マッチング
```powershell
if ($text -match "パターン") {
    $Matches[0]  # マッチした全体
    $Matches[1]  # 1つ目のグループ
}
```

### 置換
```powershell
$text -replace "検索", "置換"
$text -replace '(\d+)', 'Number: $1'
```

### よく使うパターン
```powershell
\d          # 数字
\w          # 英数字とアンダースコア
\s          # 空白文字
.           # 任意の1文字
*           # 0回以上の繰り返し
+           # 1回以上の繰り返し
?           # 0または1回
^           # 行頭
$           # 行末
[abc]       # a,b,cのいずれか
[0-9]       # 0-9の範囲
(...)       # グループ化
```

## デバッグ・パフォーマンス

```powershell
# デバッグ
Write-Host "デバッグ用"
Write-Verbose "詳細情報" -Verbose
Write-Debug "デバッグ情報"

# 実行時間計測
Measure-Command { スクリプトブロック }

# 型確認
$変数.GetType().Name

# オブジェクトの中身確認
$変数 | Get-Member
$変数 | Format-List *
```

## よく使う環境変数・自動変数

```powershell
$PSVersionTable    # PowerShellバージョン
$HOME              # ホームディレクトリ
$PWD               # カレントディレクトリ
$_                 # パイプラインの現在要素
$?                 # 最後のコマンドの成功/失敗
$Error[0]          # 最後のエラー
$IsWindows         # Windowsか？
$IsLinux           # Linuxか？
$IsMacOS           # macOSか？
```

## ショートカット

```powershell
# 範囲演算子
1..10              # 1から10までの配列

# 配列結合
$array1 + $array2

# 文字列結合
$str1 + $str2
"$var1 と $var2"

# サブ式
"結果: $($a + $b)"

# コマンド置換
$(Get-Date -Format "yyyy-MM-dd")
```

## Tips

### パフォーマンス
```powershell
# ❌ 遅い
$result = 1..10000 | ForEach-Object { $_ * 2 }

# ✅ 速い
$result = foreach ($i in 1..10000) { $i * 2 }
```

### 配列に追加
```powershell
# ❌ 遅い
$array += $item

# ✅ 速い（ArrayList使用）
$list = [System.Collections.ArrayList]@()
$list.Add($item) | Out-Null
```

### 文字列連結
```powershell
# ❌ 遅い
$str = ""
1..1000 | ForEach-Object { $str += "Line $_\n" }

# ✅ 速い
$lines = 1..1000 | ForEach-Object { "Line $_" }
$str = $lines -join "`n"
```

## クイックヘルプ

```powershell
Get-Help コマンド名          # ヘルプ表示
Get-Help コマンド名 -Examples # 例を表示
Get-Command *keyword*       # コマンド検索
Get-Member                  # オブジェクトのメンバー表示
```

---

**印刷して手元に！** このチートシートがあれば、ハンズオン中にすぐ参照できます。
