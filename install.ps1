# Claude Code Windows Hooks - 一键安装脚本
# 使用方法：右键 -> 使用 PowerShell 运行

$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Claude Code Windows Hooks 安装器" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 检查是否在正确的位置运行
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$hooksDir = Join-Path $scriptDir "hooks"

if (-not (Test-Path $hooksDir)) {
    Write-Host "[错误] 找不到 hooks 目录，请确保从解压后的文件夹运行此脚本" -ForegroundColor Red
    pause
    exit 1
}

# 目标目录
$claudeDir = Join-Path $env:USERPROFILE ".claude"
$targetHooksDir = Join-Path $claudeDir "hooks"
$settingsFile = Join-Path $claudeDir "settings.json"

# Step 1: 创建目录
Write-Host "[1/4] 创建目录..." -ForegroundColor Yellow
if (-not (Test-Path $claudeDir)) {
    New-Item -ItemType Directory -Path $claudeDir -Force | Out-Null
}
if (-not (Test-Path $targetHooksDir)) {
    New-Item -ItemType Directory -Path $targetHooksDir -Force | Out-Null
}
Write-Host "  -> 目录创建完成" -ForegroundColor Green

# Step 2: 复制 hooks 文件
Write-Host "[2/4] 复制 hooks 文件..." -ForegroundColor Yellow
Copy-Item (Join-Path $hooksDir "notify.ps1") -Destination $targetHooksDir -Force
Copy-Item (Join-Path $hooksDir "statusline.ps1") -Destination $targetHooksDir -Force
Write-Host "  -> notify.ps1 已复制" -ForegroundColor Green
Write-Host "  -> statusline.ps1 已复制" -ForegroundColor Green

# Step 3: 安装 BurntToast 模块（用于桌面通知）
Write-Host "[3/4] 检查 BurntToast 模块..." -ForegroundColor Yellow
if (-not (Get-Module -ListAvailable -Name BurntToast)) {
    Write-Host "  -> 正在安装 BurntToast 模块..." -ForegroundColor Yellow
    try {
        Install-Module -Name BurntToast -Force -Scope CurrentUser -ErrorAction Stop
        Write-Host "  -> BurntToast 安装成功" -ForegroundColor Green
    } catch {
        Write-Host "  -> BurntToast 安装失败，将使用 MessageBox 作为备选" -ForegroundColor Yellow
    }
} else {
    Write-Host "  -> BurntToast 已安装" -ForegroundColor Green
}

# Step 4: 更新 settings.json
Write-Host "[4/4] 更新 settings.json..." -ForegroundColor Yellow

# 读取现有配置或创建新的
if (Test-Path $settingsFile) {
    $settings = Get-Content $settingsFile -Raw | ConvertFrom-Json
} else {
    $settings = [PSCustomObject]@{}
}

# 确保 hooks 对象存在
if (-not $settings.hooks) {
    $settings | Add-Member -NotePropertyName "hooks" -NotePropertyValue ([PSCustomObject]@{}) -Force
}

# 定义新的 hooks 配置
$notifyScript = "`"$targetHooksDir\\notify.ps1`""

$permissionHook = [PSCustomObject]@{
    matcher = ""
    hooks = @(
        [PSCustomObject]@{
            type = "command"
            command = "powershell -ExecutionPolicy Bypass -File `"$targetHooksDir\notify.ps1`" -Title `"Claude Code 需要你授权`" -Body `"回来确认操作权限`" -EventType critical"
            timeout = 10
            async = $true
        }
    )
}

$questionHook = [PSCustomObject]@{
    matcher = "AskUserQuestion"
    hooks = @(
        [PSCustomObject]@{
            type = "command"
            command = "powershell -ExecutionPolicy Bypass -File `"$targetHooksDir\notify.ps1`" -Title `"Claude Code 需要你回答`" -Body `"有问题在等你回复`" -EventType critical"
            timeout = 10
            async = $true
        }
    )
}

$stopHook = [PSCustomObject]@{
    matcher = ""
    hooks = @(
        [PSCustomObject]@{
            type = "command"
            command = "powershell -ExecutionPolicy Bypass -File `"$targetHooksDir\notify.ps1`" -Title `"Claude Code 任务完成`" -Body `"回来查看结果吧`" -EventType info"
            timeout = 10
            async = $true
        }
    )
}

$statusLine = [PSCustomObject]@{
    type = "command"
    command = "powershell -ExecutionPolicy Bypass -File `"$targetHooksDir\statusline.ps1`""
}

# 更新 hooks 配置
$settings.hooks | Add-Member -NotePropertyName "PermissionRequest" -NotePropertyValue @($permissionHook) -Force
$settings.hooks | Add-Member -NotePropertyName "PreToolUse" -NotePropertyValue @($questionHook) -Force
$settings.hooks | Add-Member -NotePropertyName "Stop" -NotePropertyValue @($stopHook) -Force

# 添加 statusLine
$settings | Add-Member -NotePropertyName "statusLine" -NotePropertyValue $statusLine -Force

# 保存配置
$settings | ConvertTo-Json -Depth 10 | Set-Content $settingsFile -Encoding UTF8
Write-Host "  -> settings.json 已更新" -ForegroundColor Green

# 完成
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  安装完成！" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "请重启 Claude Code 使配置生效。" -ForegroundColor Yellow
Write-Host ""
Write-Host "功能说明：" -ForegroundColor White
Write-Host "  - 权限请求时：桌面通知提醒你授权" -ForegroundColor Gray
Write-Host "  - Claude 提问时：桌面通知提醒你回答" -ForegroundColor Gray
Write-Host "  - 任务完成时：桌面通知提醒你查看" -ForegroundColor Gray
Write-Host "  - 状态栏：显示上下文窗口使用率" -ForegroundColor Gray
Write-Host ""
pause
