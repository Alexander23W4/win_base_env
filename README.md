# win_base_env

A reproducible Windows + Codex / ChatGPT base environment, with versioned instructions, automation templates, and a safe migration runbook.

## 应用场景

- **新 Windows 电脑**：重建开发工具链、终端命令及 Agent 工作规范，而不是复制旧系统目录。
- **新 Codex / ChatGPT 账号**：重新配置个性化指令、技能与连接器，恢复三项研究与系统维护任务。
- **日常维护**：将软件清单、任务提示词、触发策略、Safeguards、安全审核与变更记录作为配置代码持续维护。
- **灾后恢复与审计**：按版本检查预期状态，定位尚未恢复的配置；可回滚配置文件，但不把系统删除操作视为可逆。
- **跨机器协作**：共享通用方法；每台电脑的私有路径、凭据和授权单独设置。

本仓库是**公共、去标识化的配置模板**，不是 ChatGPT 账号的原始备份。不会记录其他共用账号使用者的资料、登录信息、聊天历史、实际账户/设备 ID、个人文件或原始平台数据库。

## 快速开始

1. 在目标 Windows 安装 Git，选择工作目录并克隆本仓库：
   ```powershell
   git clone https://github.com/Alexander23W4/win_base_env.git
   cd win_base_env
   ```
2. 在 PowerShell 7 或 Windows PowerShell 5.1 中先执行只读检查：
   ```powershell
   powershell -NoProfile -File .\scripts\audit.ps1
   powershell -NoProfile -File .\scripts\bootstrap.ps1
   ```
3. 审查安装计划。安装经确认的基础包需要显式操作（不自动安装可选软件）：
   ```powershell
   powershell -NoProfile -File .\scripts\bootstrap.ps1 -InstallBase
   ```
4. 登录目标 Codex / ChatGPT 账号，阅读 [账号恢复清单](account/restore.md)。先检查现有全局指令，决定是否手动合并。要在尚无全局指令的设备安装本仓库的规范，可执行：
   ```powershell
   powershell -NoProfile -File .\scripts\bootstrap.ps1 -InstallAgentInstructions
   ```
   已存在的文件会保留，脚本不会覆盖。
5. 按 [自动化清单](automations/README.md) 逐项重建任务；维护任务必须先重新批准设备、路径、清单及流转方式。**不要在新机器上直接启用旧机器的清理授权。**

## 文件结构

| 路径 | 含义 |
|---|---|
| [AGENTS.md](AGENTS.md) | Agent 行为规范、任务交付及 Safeguards |
| [account/profile.json](account/profile.json) | 经确认的个人研究方向与回答偏好 |
| [account/restore.md](account/restore.md) | 平台配置恢复步骤与未知项 |
| [codex/config.example.toml](codex/config.example.toml) | 经筛选的 Codex 设置模板（手动合并） |
| [windows/packages.json](windows/packages.json) | 已观察软件及基础安装建议 |
| [windows/local.example.json](windows/local.example.json) | 每台设备独立的本地路径与维护授权模板 |
| [automations/tasks.json](automations/tasks.json) | 三项已确认任务与提示词，另含未启用的触发模板 |
| [scripts/](scripts/) | 只读审计、可选安装、研究与 VM 启动工具 |
| [CHANGELOG.md](CHANGELOG.md) | 版本历史 |

## 迁移边界

- 安装脚本默认只显示计划。包管理器源、版本与软件许可由目标机器验证；没有 WinGet 时按软件官网手动安装。
- 平台内自动化、插件、MCP 和账号偏好不会因克隆仓库自动生效。按支持的界面或 API 重建并验证；不复制登录状态。
- 公开仓库不能存放私有覆盖文件，使用 `*.local.json`、环境变量或系统凭据管理器。
- 设备清理默认不执行，且没有无人值守删除脚本；授权后按维护任务的安全流程逐项核验。
- 首次版本基线来自已确认配置和只读盘点，不是完整镜像。部分平台设置无法可靠导出，列为待核实。

## 更新方法

每次变更先更新配置及文档，运行只读检查，核对差异与敏感信息，再提交 Git。不得把当前账号中其他使用者的资料合并到此仓库。
