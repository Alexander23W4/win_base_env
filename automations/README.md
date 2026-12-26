# Automation migration

The three active owner-confirmed tasks are represented in `tasks.json`. The schedule metadata was read from the platform; prompts are portable templates. The research tasks use Asia/Shanghai (UTC+8). Target account settings are created manually, not imported by the JSON itself.

| Task | Intended local schedule | Delivery |
|---|---|---|
| AI industry research | Monday 08:00 | Dedicated conversation |
| Anthropic research | Monday 08:00, 10:00, 12:00, 14:00, 16:00 | One designated conversation, five separate messages |
| Windows C: cleanup | Monday 09:00 | Dedicated conversation; unarmed until device-specific approval |

The source AI industry and maintenance tasks used flexible scheduling; Anthropic used an exact schedule. Recreate with equivalent supported behavior where possible. Verify actual timing and delivery.

## Passive triggers

Event-triggered or conditional tasks require an available approved connector or platform-supported monitor. Use its documented event schema and restrict filters. Do not guess available events or silently substitute polling. No owner-approved active passive trigger was verified; the example stays disabled.

## Windows maintenance

Before enabling, fill an ignored `windows/local.json` using the example, obtain explicit device-specific approvals, verify kit and documentation, and perform a read-only dry run. Never assume the old device's permissions carry over. Reports must distinguish completed, partial, skipped and failed operations. No deletion is implemented by this repository.

