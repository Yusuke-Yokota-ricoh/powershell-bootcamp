#!/usr/bin/env pwsh
# 統合演習: 最終プロジェクト
# 全5章で学んだ知識を総動員して、実践的なプロジェクトを完成させましょう

Write-Host "=== PowerShell 統合演習プロジェクト ===" -ForegroundColor Cyan
Write-Host ""

# プロジェクトを選択
Write-Host "以下のプロジェクトから1つ選択してください:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. ログ分析ツール（初級〜中級）"
Write-Host "2. バックアップシステム（中級）"
Write-Host "3. システム監視ツール（中級〜上級）"
Write-Host "4. CSVデータ処理ツール（初級〜中級）"
Write-Host "5. 自分でテーマを決める（自由課題）"
Write-Host ""

$choice = Read-Host "番号を入力してください (1-5)"

switch ($choice) {
    "1" {
        Write-Host "`n=== プロジェクト1: ログ分析ツール ===" -ForegroundColor Green
        Write-Host @"

【目標】
ログファイルを解析し、エラーや警告を抽出してレポートを作成する。

【要件】
1. ログファイルからエラー（ERROR）と警告（WARNING）を抽出
2. 日時順にソート
3. 統計情報を表示（エラー件数、警告件数）
4. 結果をCSVファイルに出力
5. エラーハンドリング（ファイルが存在しない場合など）

【使用する知識】
- 第1章: 変数、制御構造
- 第2章: 関数
- 第3章: パイプライン、Where-Object、Select-Object
- 第4章: ファイル読み込み、Select-String
- 第5章: Try-Catch、正規表現

【サンプルログファイル作成】
"@

        # サンプルログファイルを作成
        $logFile = Join-Path $HOME "sample_app.log"
        $sampleLogs = @"
2026-03-26 10:15:23 INFO: Application started
2026-03-26 10:16:45 ERROR: Database connection failed - Timeout after 30s
2026-03-26 10:17:12 WARNING: High memory usage detected: 85%
2026-03-26 10:18:00 INFO: Retry attempt 1
2026-03-26 10:18:30 ERROR: Failed to load configuration file
2026-03-26 10:19:00 INFO: Successfully reconnected to database
2026-03-26 10:20:15 WARNING: Slow query detected: 3.5s
2026-03-26 10:21:00 INFO: Processing 1000 records
2026-03-26 10:22:30 ERROR: Permission denied for user 'guest'
2026-03-26 10:23:00 INFO: Application running normally
"@
        Set-Content -Path $logFile -Value $sampleLogs
        Write-Host "`nサンプルログファイルを作成しました: $logFile" -ForegroundColor Green

        Write-Host @"

【実装のヒント】
1. Get-Content でログファイルを読み込む
2. Select-String で ERROR と WARNING を抽出
3. 正規表現で日時とメッセージを分離
4. PSCustomObject で構造化データを作成
5. Export-Csv でCSVファイルに出力

【開始】
以下のテンプレートを参考に実装してください。
"@

        Write-Host @"

# テンプレート
function Analyze-LogFile {
    param(
        [Parameter(Mandatory=`$true)]
        [string]`$LogFilePath,

        [string]`$OutputFile = "log_analysis.csv"
    )

    try {
        # TODO: ファイルの存在確認

        # TODO: ログファイルを読み込む

        # TODO: ERROR と WARNING を抽出

        # TODO: 正規表現で日時とメッセージを分離

        # TODO: 統計情報を表示

        # TODO: CSVファイルに出力

    } catch {
        Write-Host "エラー: `$(`$_.Exception.Message)" -ForegroundColor Red
    }
}

# 実行例
# Analyze-LogFile -LogFilePath "$logFile"
"@
    }

    "2" {
        Write-Host "`n=== プロジェクト2: バックアップシステム ===" -ForegroundColor Green
        Write-Host @"

【目標】
指定されたディレクトリを自動的にバックアップし、古いバックアップを削除するシステムを作成する。

【要件】
1. 指定ディレクトリを日時付きでバックアップ
2. 圧縮してバックアップ（オプション）
3. 古いバックアップ（例: 7日以上前）を自動削除
4. バックアップログを記録
5. エラーハンドリング
6. 進捗表示

【使用する知識】
- 第1章: 変数、制御構造
- 第2章: 関数、パラメータ
- 第3章: パイプライン、フィルタリング、ソート
- 第4章: ファイル操作、Copy-Item、Remove-Item
- 第5章: Try-Catch、日時操作

【実装のヒント】
1. バックアップ先ディレクトリを作成
2. Get-Date で日時を取得
3. Copy-Item -Recurse でディレクトリをコピー
4. Where-Object で古いバックアップを抽出
5. Remove-Item で削除
6. ログファイルに記録

【テンプレート】
"@

        Write-Host @"

function New-Backup {
    param(
        [Parameter(Mandatory=`$true)]
        [string]`$SourcePath,

        [Parameter(Mandatory=`$true)]
        [string]`$BackupPath,

        [int]`$RetentionDays = 7
    )

    try {
        # TODO: バックアップディレクトリ作成

        # TODO: 日時付きバックアップ名を生成

        # TODO: ファイルをコピー

        # TODO: 古いバックアップを削除

        # TODO: ログに記録

        Write-Host "バックアップ完了" -ForegroundColor Green

    } catch {
        Write-Host "エラー: `$(`$_.Exception.Message)" -ForegroundColor Red
    }
}

# 実行例
# New-Backup -SourcePath "$HOME/Documents" -BackupPath "$HOME/Backups"
"@
    }

    "3" {
        Write-Host "`n=== プロジェクト3: システム監視ツール ===" -ForegroundColor Green
        Write-Host @"

【目標】
システムのリソース（CPU、メモリ、ディスク）を監視し、閾値を超えたら警告を出すツールを作成する。

【要件】
1. CPU使用率、メモリ使用率、ディスク使用率を取得
2. 閾値（例: 80%）を超えたら警告
3. 定期的に監視（例: 5秒ごと）
4. 結果をログファイルに記録
5. HTMLレポートを生成（オプション）

【使用する知識】
- 第1章: 変数、制御構造、While
- 第2章: 関数
- 第3章: パイプライン、Measure-Object
- 第4章: ファイル書き込み
- 第5章: Try-Catch、ヒア文字列（HTMLレポート）

【実装のヒント】
1. Get-Process でプロセス情報を取得
2. While ループで定期的に実行
3. 閾値チェック
4. Add-Content でログに追記
5. HTMLレポート生成（ヒア文字列使用）

【テンプレート】
"@

        Write-Host @"

function Start-SystemMonitor {
    param(
        [int]`$Threshold = 80,
        [int]`$IntervalSeconds = 5,
        [int]`$DurationMinutes = 1
    )

    `$endTime = (Get-Date).AddMinutes(`$DurationMinutes)

    while ((Get-Date) -lt `$endTime) {
        try {
            # TODO: CPU使用率を取得（簡易版）

            # TODO: メモリ使用率を取得

            # TODO: 閾値チェック

            # TODO: ログに記録

            # TODO: 警告表示

            Start-Sleep -Seconds `$IntervalSeconds

        } catch {
            Write-Host "エラー: `$(`$_.Exception.Message)" -ForegroundColor Red
        }
    }

    Write-Host "監視終了" -ForegroundColor Green
}

# 実行例
# Start-SystemMonitor -Threshold 80 -IntervalSeconds 5 -DurationMinutes 1
"@
    }

    "4" {
        Write-Host "`n=== プロジェクト4: CSVデータ処理ツール ===" -ForegroundColor Green
        Write-Host @"

【目標】
CSVファイルを読み込み、データを加工・分析してレポートを作成する。

【要件】
1. CSVファイルを読み込む
2. データをフィルタリング（特定条件）
3. 集計（グループ化、合計、平均）
4. ソート
5. 新しいCSVファイルに出力
6. サマリーレポートを表示

【使用する知識】
- 第1章: 変数、制御構造
- 第2章: 関数
- 第3章: パイプライン、Where-Object、Select-Object、Group-Object、Measure-Object
- 第4章: Import-Csv、Export-Csv
- 第5章: Try-Catch、計算

【サンプルCSVファイル作成】
"@

        # サンプルCSVファイルを作成
        $csvFile = Join-Path $HOME "sample_sales.csv"
        $sampleData = @"
Date,Product,Category,Amount,Quantity
2026-03-01,Apple,Fruit,150,10
2026-03-01,Banana,Fruit,80,5
2026-03-01,Carrot,Vegetable,120,8
2026-03-02,Apple,Fruit,225,15
2026-03-02,Broccoli,Vegetable,200,10
2026-03-02,Orange,Fruit,180,12
2026-03-03,Banana,Fruit,96,6
2026-03-03,Carrot,Vegetable,90,6
2026-03-03,Apple,Fruit,120,8
"@
        Set-Content -Path $csvFile -Value $sampleData
        Write-Host "`nサンプルCSVファイルを作成しました: $csvFile" -ForegroundColor Green

        Write-Host @"

【実装のヒント】
1. Import-Csv でCSVを読み込む
2. Where-Object でフィルタリング
3. Group-Object でグループ化
4. Measure-Object で集計
5. Export-Csv で出力

【テンプレート】
"@

        Write-Host @"

function Process-CsvData {
    param(
        [Parameter(Mandatory=`$true)]
        [string]`$InputFile,

        [string]`$OutputFile = "processed_data.csv"
    )

    try {
        # TODO: CSVファイルを読み込む

        # TODO: データをフィルタリング（例: Amount > 100）

        # TODO: カテゴリ別に集計

        # TODO: 商品別の売上合計を計算

        # TODO: サマリーを表示

        # TODO: 結果をCSVに出力

    } catch {
        Write-Host "エラー: `$(`$_.Exception.Message)" -ForegroundColor Red
    }
}

# 実行例
# Process-CsvData -InputFile "$csvFile"
"@
    }

    "5" {
        Write-Host "`n=== プロジェクト5: 自由課題 ===" -ForegroundColor Green
        Write-Host @"

【目標】
自分でテーマを決めて、PowerShellスクリプトを作成する。

【テーマ例】
- パスワード生成ツール
- TODO管理ツール
- Webスクレイピング（API利用）
- ファイル整理ツール（拡張子別に分類）
- Gitコミット統計ツール
- Markdown目次生成ツール
- システム情報レポートツール

【必須要件】
- 全5章の知識を使うこと
- 関数を使ったモジュール化
- エラーハンドリング
- ファイル入出力
- パイプラインの活用

【開始】
自分のアイデアを実装してください！
"@
    }

    default {
        Write-Host "無効な選択です" -ForegroundColor Red
        exit 1
    }
}

Write-Host ""
Write-Host "=== 頑張ってください！ ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "【ヒント】"
Write-Host "- docs/CHEATSHEET.md を参照"
Write-Host "- examples/ のサンプルコードを参考に"
Write-Host "- 解答例は作成しないので、自分で考えて実装してください"
Write-Host "- 完成したら tools/validate.ps1 で動作確認"
Write-Host "- GitHub にプッシュして成果を共有しましょう！"
Write-Host ""
