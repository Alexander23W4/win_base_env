# ChatGPT / Codex account recovery

1. Authenticate normally on the intended account/device; do not copy authentication or application-state files.
2. Review `../AGENTS.md` and `profile.json`; adapt the relevant portions to supported custom instructions or project instructions. Only add owner-approved information to account memory.
3. Review Codex settings. Merge individually verified values from `../codex/config.example.toml` into the target configuration. Preserve the target platform's sandbox and approval policies. Never replace an entire generated config.
4. Connect GitHub using its official authentication UI/CLI. Verify account and repository scope. Authorize only the intended repository and operations. GitHub connector was not installed at the baseline; recheck current availability rather than assuming it is connected.
5. Review desired plugins/skills (research, browser/computer use, local Windows storage governance) and reinstall authorized components from trusted sources. For MCP servers, verify their command, arguments, scopes and authentication independently. Supply secrets via approved credential mechanisms. No raw MCP settings exported.
6. Recreate the three active task definitions from `../automations/tasks.json`. Choose a destination conversation, verify time zone and schedule, test once safely, and verify delivery. Avoid duplicates. Do not import IDs from an old account.
7. Passive/condition-based tasks: no owner-confirmed active passive trigger was verified. Use the disabled example only after selecting supported trigger and scope through the platform.
8. Dots, memory, analytics settings, exact UI preferences and custom instructions could not be reliably attributed/exported here; review and restore manually only after explicit confirmation. Do not transfer other shared-account users' settings.

## AQANCERL 项目偏好

换账号后，把 [AQANCERL 计划](../AGENTS.md#aqancerl-计划) 一节放进对应项目的指令。共用账号时把它限定在该项目。首次接续先核对 `master` 的最新 SHA、`.github/workflows/npc.yml` 和 `run-four.sh`，再查上轮总结及已选架构。迁移时只读核对，等用户指定下一步。

Codex 输入框偏好为关闭 **Show predictions**。在目标设备上手动核对开关。

## Verification

- New account works independently and uses the expected language/technical depth.
- Agent instructions are present in project/global scope as intended.
- Ask which paths can be edited in AQANCERL and what triggers regression. Confirm the answer covers `npc/`, the `@@` suffix and manual-only updates to `win_base_env`.
- All authorized connections work with least privilege.
- Scheduling has the intended local time and destination; no duplicate tasks.
- Host maintenance task remains unarmed until the new machine's owner validates and approves each path.

