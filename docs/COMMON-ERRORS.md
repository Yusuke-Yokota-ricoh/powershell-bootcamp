# よくあるエラーと解決方法

PowerShellを学習する際によく遭遇するエラーと、その解決方法をまとめました。

---

## 🚨 構文エラー

### エラー1: 変数に $ がない

```powershell
# ❌ エラー
name = "Taro"
```

**エラーメッセージ:**
```
The term 'name' is not recognized as the name of a cmdlet, function, script file, or operable program.
```

**原因:** PowerShellの変数は必ず `$` で始める必要があります。

**解決方法:**
```powershell
# ✅ 正しい
$name = "Taro"
```

---

### エラー2: 比較演算子が間違っている

```powershell
# ❌ エラー
if ($age > 20) {
    Write-Host "20歳以上"
}
```

**エラーメッセージ:**
```
The '<' operator is reserved for future use.
```
または
```
The '>' operator is reserved for future use.
```

**原因:** PowerShellでは `>`, `<`, `==` などの演算子は使えません。

**解決方法:**
```powershell
# ✅ 正しい
if ($age -gt 20) {
    Write-Host "20歳以上"
}
```

**比較演算子一覧:**
- `==` → `-eq`
- `!=` → `-ne`
- `>` → `-gt`
- `>=` → `-ge`
- `<` → `-lt`
- `<=` → `-le`

---

### エラー3: 括弧の閉じ忘れ

```powershell
# ❌ エラー
if ($number -gt 5 {
    Write-Host "5より大きい"
}
```

**エラーメッセージ:**
```
Missing closing ')' in expression.
```

**原因:** 条件式の括弧が閉じられていません。

**解決方法:**
```powershell
# ✅ 正しい
if ($number -gt 5) {
    Write-Host "5より大きい"
}
```

---

### エラー4: 配列アクセスで $ がない

```powershell
# ❌ エラー
$fruits = @("apple", "banana", "orange")
Write-Host fruits[0]
```

**エラーメッセージ:**
```
The term 'fruits' is not recognized...
```

**原因:** 配列変数にアクセスする際も `$` が必要です。

**解決方法:**
```powershell
# ✅ 正しい
$fruits = @("apple", "banana", "orange")
Write-Host $fruits[0]
```

---

### エラー5: 変数名のタイポ

```powershell
# ❌ エラー
$message = "Hello"
Write-Host $mesage  # 'message' の s が抜けている
```

**出力:**
```
（何も表示されない、または空行）
```

**原因:** 変数名のスペルミス。PowerShellは未定義の変数を `$null` として扱います。

**解決方法:**
```powershell
# ✅ 正しい
$message = "Hello"
Write-Host $message
```

**デバッグのコツ:**
```powershell
# StrictModeを使うとエラーになる
Set-StrictMode -Version Latest
Write-Host $mesage  # これでエラーが出る
```

---

## 📁 ファイル操作のエラー

### エラー6: ファイルが見つからない

```powershell
# ❌ エラー
Get-Content "nonexistent.txt"
```

**エラーメッセージ:**
```
Get-Content: Cannot find path '...\nonexistent.txt' because it does not exist.
```

**原因:** 指定したファイルが存在しません。

**解決方法:**
```powershell
# ✅ 正しい（存在確認してから読み込む）
if (Test-Path "file.txt") {
    Get-Content "file.txt"
} else {
    Write-Host "ファイルが見つかりません"
}
```

---

### エラー7: パスの区切り文字が間違っている

```powershell
# ❌ 悪い例（Windowsでしか動かない）
$path = "C:\Users\name\file.txt"
```

**原因:** ハードコードされたパスはクロスプラットフォームで動作しません。

**解決方法:**
```powershell
# ✅ 正しい（クロスプラットフォーム対応）
$path = Join-Path $HOME "Documents" "file.txt"
```

---

### エラー8: ファイルが既に存在する

```powershell
# ❌ エラー
New-Item "existing.txt" -ItemType File
```

**エラーメッセージ:**
```
New-Item: The file '...\existing.txt' already exists.
```

**原因:** ファイルが既に存在している状態で作成しようとしています。

**解決方法:**
```powershell
# ✅ 正しい（上書きする場合）
New-Item "file.txt" -ItemType File -Force

# または存在確認
if (-not (Test-Path "file.txt")) {
    New-Item "file.txt" -ItemType File
}
```

---

## 🔧 関数のエラー

### エラー9: Write-Host を戻り値と勘違い

```powershell
# ❌ 間違った理解
function Get-Value {
    Write-Host "42"
}

$result = Get-Value
Write-Host "結果: $result"  # 結果: （空）
```

**原因:** `Write-Host` は画面に表示するだけで、戻り値にはなりません。

**解決方法:**
```powershell
# ✅ 正しい
function Get-Value {
    42  # または return 42
}

$result = Get-Value
Write-Host "結果: $result"  # 結果: 42
```

---

### エラー10: パラメータの順序が違う

```powershell
function Greet {
    param($FirstName, $LastName)
    Write-Host "Hello, $FirstName $LastName"
}

# ❌ エラー（順序が逆）
Greet "Yamada" "Taro"
```

**出力:**
```
Hello, Yamada Taro
```

**原因:** パラメータ名を省略すると、順序通りに割り当てられます。

**解決方法:**
```powershell
# ✅ 正しい（パラメータ名を明示）
Greet -FirstName "Taro" -LastName "Yamada"

# または順序を正しく
Greet "Taro" "Yamada"
```

---

### エラー11: スコープの問題

```powershell
# ❌ エラー
$globalVar = "外側"

function Test {
    $globalVar = "内側"
}

Test
Write-Host $globalVar  # 出力: 外側（変更されない）
```

**原因:** 関数内の変数はローカルスコープです。

**解決方法:**
```powershell
# ✅ 正しい（グローバルスコープを明示）
$global:globalVar = "外側"

function Test {
    $global:globalVar = "内側"
}

Test
Write-Host $global:globalVar  # 出力: 内側
```

---

## 🔄 パイプラインのエラー

### エラー12: $_ を使う場所を間違える

```powershell
# ❌ エラー
$numbers = 1..10
$doubled = $numbers * 2  # エラー
```

**原因:** 配列全体に演算子を使おうとしています。

**解決方法:**
```powershell
# ✅ 正しい
$numbers = 1..10
$doubled = $numbers | ForEach-Object { $_ * 2 }
```

---

### エラー13: パイプラインでプロパティ名を間違える

```powershell
# ❌ エラー
Get-ChildItem | Select-Object -Property name, size
```

**出力:**
```
name     size
----     ----
file.txt
dir
```

**原因:** プロパティ名の大文字小文字は通常問題ないですが、正しいプロパティ名は `Name` と `Length` です。

**解決方法:**
```powershell
# ✅ 正しい
Get-ChildItem | Select-Object -Property Name, Length

# プロパティを確認
Get-ChildItem | Get-Member -MemberType Property
```

---

## 🎯 正規表現のエラー

### エラー14: エスケープが必要な文字を忘れる

```powershell
# ❌ エラー
$text = "Price: $100"
$result = $text -replace "$100", "¥100"  # マッチしない
```

**原因:** `$` は正規表現で特殊な意味を持ちます。

**解決方法:**
```powershell
# ✅ 正しい（シングルクォート使用）
$text = 'Price: $100'
$result = $text -replace '\$100', '¥100'

# またはエスケープ
$result = $text -replace "`$100", "¥100"
```

---

### エラー15: 正規表現でマッチしない

```powershell
# ❌ エラー
$email = "user@example.com"
if ($email -match "user@example.com") {
    # ドット(.)が任意の文字にマッチするため、意図しないマッチも起こる
}
```

**原因:** `.` は正規表現で「任意の1文字」を意味します。

**解決方法:**
```powershell
# ✅ 正しい（ドットをエスケープ）
if ($email -match "user@example\.com") {
    Write-Host "マッチ"
}

# または正規表現を使わない
if ($email -eq "user@example.com") {
    Write-Host "完全一致"
}
```

---

## 💥 実行時エラー

### エラー16: ゼロ除算

```powershell
# ❌ エラー
$result = 10 / 0
```

**エラーメッセージ:**
```
Attempted to divide by zero.
```

**解決方法:**
```powershell
# ✅ 正しい（Try-Catchで捕捉）
try {
    $result = 10 / 0
} catch {
    Write-Host "エラー: ゼロで割ることはできません"
}

# または事前チェック
if ($denominator -ne 0) {
    $result = $numerator / $denominator
}
```

---

### エラー17: 配列の範囲外アクセス

```powershell
# ❌ エラー
$array = @(1, 2, 3)
Write-Host $array[10]  # 何も表示されない（エラーにならない）
```

**原因:** PowerShellは範囲外アクセスを `$null` として扱います。

**解決方法:**
```powershell
# ✅ 正しい（範囲チェック）
$array = @(1, 2, 3)
$index = 10

if ($index -lt $array.Count) {
    Write-Host $array[$index]
} else {
    Write-Host "インデックスが範囲外です"
}
```

---

### エラー18: null参照

```powershell
# ❌ エラー
$text = $null
$length = $text.Length  # エラー
```

**エラーメッセージ:**
```
You cannot call a method on a null-valued expression.
```

**解決方法:**
```powershell
# ✅ 正しい（nullチェック）
if ($text) {
    $length = $text.Length
} else {
    Write-Host "変数がnullです"
}

# または
$length = if ($text) { $text.Length } else { 0 }
```

---

## 🖥️ 環境依存のエラー

### エラー19: 実行ポリシーエラー（Windows）

```powershell
# ❌ エラー
./script.ps1
```

**エラーメッセージ:**
```
script.ps1 cannot be loaded because running scripts is disabled on this system.
```

**原因:** Windowsの実行ポリシーでスクリプト実行が制限されています。

**解決方法:**
```powershell
# ✅ 実行ポリシーを変更（管理者権限不要）
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# または一時的に実行
pwsh -ExecutionPolicy Bypass -File script.ps1
```

---

### エラー20: コマンドが見つからない（Linux/macOS）

```bash
# ❌ エラー
./script.ps1
```

**エラーメッセージ:**
```
bash: ./script.ps1: Permission denied
```

**原因:** 実行権限がありません。

**解決方法:**
```bash
# ✅ 実行権限を付与
chmod +x script.ps1
./script.ps1

# またはpwshコマンドで実行
pwsh script.ps1
```

---

## 🔍 デバッグのコツ

### 変数の中身を確認

```powershell
# 変数の値を表示
Write-Host "変数: $変数"

# 変数の型を確認
$変数.GetType().Name

# オブジェクトの中身を確認
$変数 | Format-List *
$変数 | Get-Member
```

### エラー情報を詳しく見る

```powershell
# 最後のエラーを確認
$Error[0]

# エラーの詳細
$Error[0] | Format-List * -Force

# エラーをクリア
$Error.Clear()
```

### StrictMode を使う

```powershell
# 未定義変数などをエラーにする
Set-StrictMode -Version Latest

# これでエラーになる
Write-Host $undefinedVariable
```

---

## 📚 参考資料

- **公式ドキュメント**: https://learn.microsoft.com/powershell/
- **Get-Help**: `Get-Help コマンド名 -Examples`
- **Get-Command**: `Get-Command *keyword*`
- **チートシート**: [CHEATSHEET.md](CHEATSHEET.md)

---

**困ったときは**: エラーメッセージをGoogleで検索するか、コミュニティで質問しましょう！
