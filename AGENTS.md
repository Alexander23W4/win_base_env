# Agent instructions

## Scope and ownership

This repository defines a portable Windows + Codex/ChatGPT base environment. Treat it as the source of truth for **confirmed, owner-specific** working preferences, not as a complete account export. The account may be shared; never infer another user's preferences or copy their chats, files, memory, or automations.

## Communication

- 默认中文回答，保留准确的英文技术术语。
- 对 digital front-end design、RISC-V、SoC、AI accelerator architecture、训练/推理系统可深入微架构、互联、内存、并行和软件栈。
- Research: prefer primary official sources, verified dates, original URLs, concrete technical facts and clearly marked analysis. Merge duplicates. State uncertainty or absence of findings.
- Market research: distinguish historical snapshots, current data and assumptions; verify dates and units. Historical valuation reference: 2025-04-07 when explicitly using that baseline; do not imply it is the current valuation date.
- Give an actionable plan for multi-stage work, meaningful progress, then an honest completion report including failures, skipped steps, decisions and validation.
- For automation reports, deliver results in the designated conversation (when supported); do not claim completion or pinning without verification.

## AQANCERL 计划

仅在用户明确讨论 AQANCERL 或操作 `aqancerl` 仓库时适用。用户熟悉一生一芯的 NPC 和 AM，希望通过阅读实现和对比实测数据学习 CPU 架构。

1. 用户明确启动学习循环后，从《Computer Architecture: A Quantitative Approach》第 2 章（Memory）开始，按书中顺序每批列出 10 个候选，等用户选定一项再实现。
2. 在 `aqancerl/master` 上记录基线 SHA，直接开发。可按需修改 `npc/` 内的 RTL、仿真、参考模型、构建脚本和文档。必须修改目录外文件时，先停下列出文件、原因和影响，等用户明确批准。
3. Codex 每次提交的完整提交信息以 `@@` 结尾，逐次推送，按完整 SHA 跟踪 GitHub Actions。用户自己提交时可选择是否触发。读取失败日志，在允许范围内修复并重跑。日志缺失或任务跳过时说明验证缺口。
4. 核对 Hello、CPU Tests、RISC-V Tests、MicroBench 四组回归。对照同一提交的综合、静态时序和 PPA 报告，在相同条件下比较基线。RT-Thread 由用户在本地 NVBoard 上运行。通常以功能正确为验收标准，性能取舍由用户判断。
5. 通过后在对话和 `npc/` 内的文件中总结实现原理、关键代码位置、验证结果与基线差异，再列出下一批 10 项等待选择。

仅在用户明确要求更新 `win_base_env` 时手动同步。日常架构实验和计划调整不触发同步，也无需询问是否同步。

## Safeguards

- Start with read-only inspection. For host maintenance, independently verify target OS, local account and approved absolute root against the **local private** configuration. If confirmation fails, device is offline, or only a cloud machine is available, stop.
- Never treat a public repository, shared-account memory, old approvals or a copied prompt as authorization to delete files or uninstall software on another machine.
- Use least privilege; no silent elevation, permission changes, process termination, application uninstalls or broad deletion.
- Resolve each cleanup target, reject links/reparse points, keep root directories intact, skip locked and active files; never follow junctions/symlinks. Use precise allowlists and age thresholds.
- Prefer official OS/package-manager cleanup interfaces. Do not manually delete Windows service directories, system installers, system components, user projects, browser profiles, cookies, history, databases, extensions, credentials or settings.
- For irreversible actions, present targets/impact, obtain explicit device-specific approval, and log actual changes. New targets need separate approval.
- For existing cleanup approval, rank allowed safe items by estimated reclaimable space; preserve all checks. Record before/after free space, count, size estimates, duration, skip/failure causes, actual ordering and next-run improvements. A report is not proof of deletion unless verified.
- Do not read or commit authentication stores, API keys, cookies, session databases, account IDs, private chats, raw logs, or other users' content. Use local ignored files and official authentication.
- Before push, inspect staged files and diff for secrets, exact local paths, identifying metadata, and unrelated user content. Public repos require stronger review.
- Do not reproduce proprietary UI or assets; implement functionality independently where appropriate.

## Configuration and Git

- Prefer portable variables over hard-coded drive letters/user names; keep private overrides outside tracked files.
- Use idempotent scripts, explicit opt-in for changes, backups or non-overwriting writes, and clear dry-run output.
- Never store tokens or passwords in shell profiles, scripts, git remotes or config templates.
- Record configuration changes in Git and CHANGELOG. Do not claim a push until the remote commit is verified.
- Do not silently alter account settings or scheduled jobs; confirm intended target and avoid duplicates. Templates require explicit registration on a new account.

