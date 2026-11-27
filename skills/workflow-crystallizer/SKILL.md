---
name: workflow-crystallizer
description: Workspace-local stable workflow compiler skill. Explicitly invoked by the user after a dynamic workflow proves repeatable; distills run artifacts into a reusable workflow-<slug>/SKILL.md with default expert mappings, verbal overrides, and a pre-flight confirmation gate, written to the current workspace's local skills directory.
disable-model-invocation: true
---

# Stable Workflow Compiler (`workflow-crystallizer`)

This skill compiles a proven dynamic run into a **workspace-local reusable workflow** standing on top of `workflow`, `task-orchestrator`, and `task-worker` without reinventing scheduling rules.

## Workspace Storage Rules

- Save strictly inside the current project workspace's local skills directory (`.cursor/skills/` -> `.claude/skills/` -> `.agents/skills/` -> `.pi/skills/`, or explicit `skills/`; create the harness default if absent).
- Write flat to `<workspace-skills-dir>/workflow-<slug>/SKILL.md` with matching frontmatter `name: workflow-<slug>` and `disable-model-invocation: true`.

## Compilation Process

1. **Extract Proven Skeleton**: Read `<workspace>/.workflow-runs/<run-id>/` (`blueprint.md`, `ledger.md`, retrospective) to distill the workflow slug, trigger scenarios, dependency topology, default experts (binding workspace `expert-*` where available), required evidence, and battle-tested guardrails (at most 1 concise follow-up if needed).
2. **Generate Draft**: Follow [references/stable-workflow-template.md](references/stable-workflow-template.md) and include three mandatory mechanisms: (1) default expert & dependency table; (2) verbal dynamic override of any node; (3) pre-flight roster confirmation gate unless the user explicitly says "start directly".
3. **Suggest Asset Promotion**: If a temporary owner performed smoothly during the run, ask whether to promote it into `<workspace-skills-dir>/expert-<slug>/SKILL.md` via `create-expert`.
4. **Write After Approval**: Show the complete draft and target workspace path; write only after approval and optionally validate with `validate-workspace-skills.py`.

## References

- Stable workflow `SKILL.md` template: see [references/stable-workflow-template.md](references/stable-workflow-template.md)
