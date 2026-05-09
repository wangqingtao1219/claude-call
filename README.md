# Claude Code Windows Hooks

为 Claude Code 添加 Windows 桌面通知和状态栏显示功能。

## 功能

- **桌面通知**：权限请求、提问、任务完成时自动弹出通知
- **状态栏**：显示当前目录、模型、上下文窗口使用率

## 安装

### 方式一：一键安装（推荐）

1. 下载本仓库 ZIP 文件并解压
2. 右键 `install.ps1` → 选择"使用 PowerShell 运行"
3. 重启 Claude Code

### 方式二：通过 Skills 安装

```bash
npx skills add wangqingtao1219/claude-call
```

然后让 Claude 帮你安装。

## 卸载

右键 `uninstall.ps1` → 选择"使用 PowerShell 运行"

## 依赖

- Windows 10/11
- PowerShell 5.1+
- BurntToast 模块（安装脚本会自动安装）

## 效果预览

**状态栏示例：**
```
wqt | mimo-v2.5 | context ########.---------- 45%
```

**桌面通知示例：**
- 权限请求："Claude Code 需要你授权 - 回来确认操作权限"
- 任务完成："Claude Code 任务完成 - 回来查看结果吧"

## 作者

[@wangqingtao1219](https://github.com/wangqingtao1219)

## License

MIT
