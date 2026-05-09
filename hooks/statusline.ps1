[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$json = $input | Out-String | ConvertFrom-Json
$pct = [math]::Round($json.context_window.used_percentage)
$full = [math]::Round($pct / 5)
$empty = 20 - $full
$bar = ("#" * $full) + ("-" * $empty)
$dir = Split-Path -Leaf (Get-Location)
$model = $env:ANTHROPIC_MODEL

# ANSI 颜色
$ESC = [char]27
$RESET = "$ESC[0m"
$YELLOW = "$ESC[33m"
$RED = "$ESC[31m"

# 根据百分比设置颜色
if ($pct -ge 80) {
    $color = $RED
} elseif ($pct -ge 40) {
    $color = $YELLOW
} else {
    $color = $RESET
}

Write-Output "$dir | $model | ${color}context $bar $pct%$RESET"
