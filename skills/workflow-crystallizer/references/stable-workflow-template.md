# Stable Workflow `SKILL.md` Template (Workspace-Local)

Used by `workflow-crystallizer` when writing `<workspace-skills-dir>/workflow-<slug>/SKILL.md`:

```markdown
---
name: workflow-<slug>
description: <One sentence describing the recurring workspace workflow and trigger scenario. Includes default expert mapping and dependency flow, supports verbal overrides, and requires pre-flight confirmation unless the user says "start directly".>
disable-model-invocation: true
---

# <Workflow Display Name> (Stable Workflow)

## Scope & Acceptance
- **When to Use**: <Trigger scenario>
- **Final Acceptance Criteria**: <Completion signs and verifiable evidence>
- **Protocol Kernel**: Runs at the tier detected by `workflow`; coordinated end-to-end by `task-orchestrator` with `task-worker` wrapping execution nodes.

## Default Experts, Delivery Notes & Boundaries (Verbal Overrides Supported)

| Node | Role | Default Expert (`expert-*` / Bot) | Delivery / Env Note | Owns | Not Owns | Dependencies | Deliverables & Verification Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |
| N1 | ... | `expert-<slug>` | Same-host / note | ... | ... | None | ... |
| N2 | ... | `expert-<slug>` | Same-host / note | ... | ... | N1 (approved by orchestrator) | ... |

> **Verbal Override Rule**: The user may override any default expert, add/skip nodes, or take over a node verbally at invocation time. If a default expert is missing locally, run `workflow-review` or auto-fill a temporary owner wrapped with `task-worker` per user preference.

## Pre-Flight Confirmation Gate (Mandatory)

1. **Unless the user explicitly says "start directly"**:
   - Do not dispatch yet.
   - Present the goal, active tier, full node roster (marking any verbal overrides), dependencies, and red lines, and ask: "Approve launching with this roster and scope?"
   - Once approved, launch immediately via `task-orchestrator`.
2. **If the user explicitly says "start directly"**:
   - Briefly echo the active mapping, verify required inputs exist, and launch immediately.

## Topology & Merge Rules
- **Serial Dependencies**: <Explicit order>
- **Parallel Tracks & Resource Isolation**: <Concurrent tracks and isolation rules>
- **Integration Verification**: <How converging tracks are verified together>

## Battle-Tested Guardrails
- <Specific pitfalls and commonly missed checks distilled from prior runs>

## Confirmation Red Lines
- Scope expansion, merging to protected branches, production releases, irreversible deletion, purchases/high-cost external actions, outbound sends (plus workflow-specific red lines) require user approval.
```
