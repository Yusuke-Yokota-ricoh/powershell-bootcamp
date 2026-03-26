#!/usr/bin/env pwsh
# PowerShell インタラクティブクイズ

param(
    [Parameter(Mandatory=$false)]
    [ValidateRange(1, 5)]
    [int]$Chapter = 0,

    [switch]$Random,
    [switch]$All
)

Write-Host "=== PowerShell インタラクティブクイズ ===" -ForegroundColor Cyan
Write-Host ""

# パス設定
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$rootDir = Split-Path -Parent $scriptDir
$quizzesDir = Join-Path $rootDir "quizzes"

# スコア管理
$score = 0
$totalQuestions = 0

# クイズデータを読み込む
function Load-Quiz {
    param([int]$ChapterNum)

    $quizFile = Join-Path $quizzesDir "chapter${ChapterNum}.json"

    if (-not (Test-Path $quizFile)) {
        Write-Host "エラー: 第${ChapterNum}章のクイズが見つかりません" -ForegroundColor Red
        return $null
    }

    try {
        $content = Get-Content $quizFile -Raw | ConvertFrom-Json
        return $content
    } catch {
        Write-Host "エラー: クイズの読み込みに失敗しました: $($_.Exception.Message)" -ForegroundColor Red
        return $null
    }
}

# 選択式クイズを表示
function Show-MultipleChoice {
    param(
        [int]$QuestionNumber,
        [PSCustomObject]$Question
    )

    Write-Host ""
    Write-Host "【問題 ${QuestionNumber}】" -ForegroundColor Yellow
    Write-Host $Question.question
    Write-Host ""

    # 選択肢を表示
    $choices = $Question.choices
    for ($i = 0; $i -lt $choices.Count; $i++) {
        $letter = [char](65 + $i)  # A, B, C, D...
        Write-Host "  [$letter] $($choices[$i])"
    }

    Write-Host ""

    # 回答を受け取る
    do {
        $answer = (Read-Host "あなたの答え (A-$([char](65 + $choices.Count - 1)))").ToUpper()
        $answerIndex = [int][char]$answer - 65
    } while ($answerIndex -lt 0 -or $answerIndex -ge $choices.Count)

    # 正解チェック
    $correctIndex = $Question.correct
    $correctLetter = [char](65 + $correctIndex)

    if ($answerIndex -eq $correctIndex) {
        Write-Host ""
        Write-Host "✓ 正解！" -ForegroundColor Green
        $script:score++
    } else {
        Write-Host ""
        Write-Host "✗ 不正解" -ForegroundColor Red
        Write-Host "正解は [$correctLetter] でした" -ForegroundColor Yellow
    }

    # 解説を表示
    if ($Question.explanation) {
        Write-Host ""
        Write-Host "【解説】" -ForegroundColor Cyan
        Write-Host $Question.explanation
    }

    $script:totalQuestions++
}

# 正誤問題を表示
function Show-TrueFalse {
    param(
        [int]$QuestionNumber,
        [PSCustomObject]$Question
    )

    Write-Host ""
    Write-Host "【問題 ${QuestionNumber}】" -ForegroundColor Yellow
    Write-Host $Question.question
    Write-Host ""
    Write-Host "  [A] 正しい"
    Write-Host "  [B] 誤り"
    Write-Host ""

    # 回答を受け取る
    do {
        $answer = (Read-Host "あなたの答え (A/B)").ToUpper()
    } while ($answer -ne "A" -and $answer -ne "B")

    # 正解チェック
    $isCorrect = ($answer -eq "A" -and $Question.correct -eq $true) -or
                 ($answer -eq "B" -and $Question.correct -eq $false)

    if ($isCorrect) {
        Write-Host ""
        Write-Host "✓ 正解！" -ForegroundColor Green
        $script:score++
    } else {
        Write-Host ""
        Write-Host "✗ 不正解" -ForegroundColor Red
        $correctAnswer = if ($Question.correct) { "A (正しい)" } else { "B (誤り)" }
        Write-Host "正解は $correctAnswer でした" -ForegroundColor Yellow
    }

    # 解説を表示
    if ($Question.explanation) {
        Write-Host ""
        Write-Host "【解説】" -ForegroundColor Cyan
        Write-Host $Question.explanation
    }

    $script:totalQuestions++
}

# 穴埋め問題を表示
function Show-FillBlank {
    param(
        [int]$QuestionNumber,
        [PSCustomObject]$Question
    )

    Write-Host ""
    Write-Host "【問題 ${QuestionNumber}】" -ForegroundColor Yellow
    Write-Host $Question.question
    Write-Host ""

    $answer = Read-Host "あなたの答え"

    # 正解チェック（複数の正解を許容）
    $correctAnswers = $Question.correct
    if ($correctAnswers -is [string]) {
        $correctAnswers = @($correctAnswers)
    }

    $isCorrect = $correctAnswers -contains $answer

    if ($isCorrect) {
        Write-Host ""
        Write-Host "✓ 正解！" -ForegroundColor Green
        $script:score++
    } else {
        Write-Host ""
        Write-Host "✗ 不正解" -ForegroundColor Red
        Write-Host "正解は: $($correctAnswers -join ' または ') でした" -ForegroundColor Yellow
    }

    # 解説を表示
    if ($Question.explanation) {
        Write-Host ""
        Write-Host "【解説】" -ForegroundColor Cyan
        Write-Host $Question.explanation
    }

    $script:totalQuestions++
}

# クイズを実行
function Start-Quiz {
    param([int]$ChapterNum)

    Write-Host "=== 第${ChapterNum}章: クイズスタート ===" -ForegroundColor Green
    Write-Host ""

    $quiz = Load-Quiz -ChapterNum $ChapterNum
    if (-not $quiz) {
        return
    }

    Write-Host "タイトル: $($quiz.title)" -ForegroundColor Cyan
    Write-Host "問題数: $($quiz.questions.Count)問"
    Write-Host ""

    Start-Sleep -Seconds 2

    # 問題を出題
    $questions = $quiz.questions
    if ($Random) {
        $questions = $questions | Get-Random -Count $questions.Count
    }

    $questionNumber = 1
    foreach ($question in $questions) {
        switch ($question.type) {
            "multiple_choice" {
                Show-MultipleChoice -QuestionNumber $questionNumber -Question $question
            }
            "true_false" {
                Show-TrueFalse -QuestionNumber $questionNumber -Question $question
            }
            "fill_blank" {
                Show-FillBlank -QuestionNumber $questionNumber -Question $question
            }
        }
        $questionNumber++

        Write-Host ""
        Write-Host "---" -ForegroundColor DarkGray
    }
}

# 結果を表示
function Show-Results {
    Write-Host ""
    Write-Host "=== クイズ終了 ===" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "正解数: $score / $totalQuestions" -ForegroundColor White

    $percentage = if ($totalQuestions -gt 0) {
        [math]::Round(($score / $totalQuestions) * 100, 1)
    } else {
        0
    }

    Write-Host "正答率: ${percentage}%" -ForegroundColor White
    Write-Host ""

    # 評価
    if ($percentage -eq 100) {
        Write-Host "🎉 完璧です！素晴らしい！" -ForegroundColor Green
    } elseif ($percentage -ge 80) {
        Write-Host "✓ 優秀です！よく理解しています。" -ForegroundColor Green
    } elseif ($percentage -ge 60) {
        Write-Host "△ 良い調子です。もう少し復習しましょう。" -ForegroundColor Yellow
    } else {
        Write-Host "✗ 頑張りましょう！教材を読み直してみてください。" -ForegroundColor Red
    }
    Write-Host ""
}

# 使い方を表示
function Show-Usage {
    Write-Host "使い方:" -ForegroundColor Cyan
    Write-Host "  pwsh tools/quiz.ps1 -Chapter 1      # 第1章のクイズ"
    Write-Host "  pwsh tools/quiz.ps1 -Chapter 2      # 第2章のクイズ"
    Write-Host "  pwsh tools/quiz.ps1 -Chapter 1 -Random  # ランダム順で出題"
    Write-Host "  pwsh tools/quiz.ps1 -All            # 全章のクイズ"
    Write-Host ""
    Write-Host "利用可能な章:" -ForegroundColor Cyan

    for ($i = 1; $i -le 5; $i++) {
        $quizFile = Join-Path $quizzesDir "chapter${i}.json"
        if (Test-Path $quizFile) {
            $quiz = Get-Content $quizFile -Raw | ConvertFrom-Json
            Write-Host "  第${i}章: $($quiz.title)"
        }
    }
    Write-Host ""
}

# メイン処理
if ($All) {
    # 全章のクイズ
    for ($i = 1; $i -le 5; $i++) {
        Start-Quiz -ChapterNum $i
    }
    Show-Results
} elseif ($Chapter -gt 0) {
    # 特定の章のクイズ
    Start-Quiz -ChapterNum $Chapter
    Show-Results
} else {
    # 使い方を表示
    Show-Usage
}

Write-Host "お疲れさまでした！" -ForegroundColor Cyan
Write-Host ""
