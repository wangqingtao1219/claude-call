---
name: claude-call
description: 为 Windows 用户安装 Claude Code 桌面通知 hooks 和状态栏。触发条件：用户说"安装通知"、"安装hooks"、"桌面通知"、"状态栏"，或询问如何设置 Claude Code 提醒功能时使用。
---

# Claude Code Windows Hooks

为 Claude Code 添加 Windows 桌面通知和状态栏功能的 Skill。

## 功能

1. **桌面通知 hooks** - 在以下场景弹出 Windows 通知：
   - Claude Code 需要权限授权时
   - Claude 向用户提问时
   - Claude Code 任务完成时

2. **状态栏** - 显示当前目录、模型名称、上下文窗口使用率

## 安装方法

当用户要求安装时，执行以下步骤：

### 步骤 1：下载文件

告诉用户从 GitHub 下载 ZIP 文件：
```
https://github.com/wangqingtao1219/claude-call/archive/refs/heads/main.zip
```

或者如果用户已克隆仓库，直接使用本地文件。

### 步骤 2：运行安装脚本

让用户运行 install.ps1：
```powershell
# 如果直接在 PowerShell 中运行
powershell -ExecutionPolicy Bypass -File "下载路径\claude-call-main\install.ps1"
```

或者让用户右键点击 install.ps1 → 选择"使用 PowerShell 运行"。

### 步骤 3：重启 Claude Code

安装完成后，提示用户重启 Claude Code 使配置生效。

## 卸载方法

运行 uninstall.ps1 即可完全移除所有 hooks 配置。

## 文件结构

- `hooks/notify.ps1` - 通知脚本
- `hooks/statusline.ps1` - 状态栏脚本
- `install.ps1` - 安装脚本
- `uninstall.ps1` - 卸载脚本

## 依赖

- Windows 10/11
- BurntToast PowerShell 模块（安装脚本会自动安装）

## 注意事项

- 安装脚本会自动修改 `~/.claude/settings.json`，不会覆盖其他配置
- 如果 BurntToast 安装失败，会自动降级使用 MessageBox 弹窗
