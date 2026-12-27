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

## AQANCERL 计划（筹划中）

用户熟悉一生一芯（YSYX）的 NPC 和 AM，希望在现有 `ysyx_26040135` CPU 上逐项实践前沿架构技术，通过读代码理解实现，用实测数据评价效果。

1. 启动后，从桌面上的《Computer Architecture: A Quantitative Approach》第 2 章（Memory）开始，按书中顺序每次列出 10 个候选，等用户选定一项再在 NPC 上实现。
2. 搭建可复用的 CI，每轮跑功能和性能测试，失败就修复并重跑直到通过。通常以功能正确为验收标准，性能数据由用户评估，Codex 也可在总结中分析。
3. 测试通过后，在当前对话和项目仓库的文件里都总结本轮修改，标出关键代码位置并解释实现原理。随后立即按书中顺序列出下一批 10 个候选，等待用户选择。

每次用户确定调整计划时，Codex 都要在同一轮同步更新 `win_base_env/AGENTS.md` 的本节，方便换账号后继续执行。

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

