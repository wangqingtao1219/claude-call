[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$json = $input | Out-String | ConvertFrom-Json
$pct = [math]::Round($json.context_window.used_percentage)
$full = [math]::Round($pct / 5)
$empty = 20 - $full
$bar = ("#" * $full) + ("-" * $empty)
$dir = Split-Path -Leaf (Get-Location)
$model = $env:ANTHROPIC_MODEL
Write-Output "$dir | $model | context $bar $pct%"
