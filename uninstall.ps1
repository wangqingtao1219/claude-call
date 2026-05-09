# Claude Code Windows Hooks - 卸载脚本

$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Claude Code Windows Hooks 卸载器" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$claudeDir = Join-Path $env:USERPROFILE ".claude"
$settingsFile = Join-Path $claudeDir "settings.json"
$hooksDir = Join-Path $claudeDir "hooks"

# 删除 hooks 文件
Write-Host "[1/2] 删除 hooks 文件..." -ForegroundColor Yellow
$notifyFile = Join-Path $hooksDir "notify.ps1"
$statuslineFile = Join-Path $hooksDir "statusline.ps1"

if (Test-Path $notifyFile) { Remove-Item $notifyFile -Force }
if (Test-Path $statuslineFile) { Remove-Item $statuslineFile -Force }
Write-Host "  -> hooks 文件已删除" -ForegroundColor Green

# 恢复 settings.json
Write-Host "[2/2] 恢复 settings.json..." -ForegroundColor Yellow
if (Test-Path $settingsFile) {
    $settings = Get-Content $settingsFile -Raw | ConvertFrom-Json

    # 移除 hooks 配置
    if ($settings.hooks) {
        $settings.hooks.PSObject.Properties.Remove('PermissionRequest')
        $settings.hooks.PSObject.Properties.Remove('PreToolUse')
        $settings.hooks.PSObject.Properties.Remove('Stop')

        # 如果 hooks 为空，删除整个对象
        if ($settings.hooks.PSObject.Properties.Count -eq 0) {
            $settings.PSObject.Properties.Remove('hooks')
        }
    }

    # 移除 statusLine
    $settings.PSObject.Properties.Remove('statusLine')

    $settings | ConvertTo-Json -Depth 10 | Set-Content $settingsFile -Encoding UTF8
    Write-Host "  -> settings.json 已恢复" -ForegroundColor Green
}

Write-Host ""
Write-Host "卸载完成！请重启 Claude Code。" -ForegroundColor Green
pause
