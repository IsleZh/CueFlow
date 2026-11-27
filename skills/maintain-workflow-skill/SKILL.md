---
name: maintain-workflow-skill
description: Manual workspace maintenance skill for workflows and experts. Invoked manually by the user after a run completes to review run artifacts, propose targeted improvements to workspace-local workflow-* and expert-* skills, and confirm whether well-performing temporary owners should be promoted into formal workspace experts.
disable-model-invocation: true
---

# Workspace Workflow & Expert Maintenance (`maintain-workflow-skill`)

This skill is **manually invoked by the user** after a run finishes. It evolves prompt assets strictly inside the **current project workspace** based on real execution evidence, without modifying the global shared protocol kernel.

## Maintenance Process

1. **Gather Evidence**: Read the target `<workspace>/.workflow-runs/<run-id>/` (defaulting to the latest run)—including `blueprint.md`, `ledger.md`, retrospective notes, and temporary owner prompts—and scan the current workspace's local skills directory for `workflow-*` and `expert-*`.
2. **Present a 4-Axis Proposal (Confirm Before Writing)**: Use [references/maintenance-checklist.md](references/maintenance-checklist.md) to present concise, evidence-backed proposals in one pass:
   - **Existing Workspace Workflows**: Propose targeted refinements for real rework, missed checks, or boundary friction (if the run proved a brand-new reusable flow, suggest `workflow-crystallizer`).
   - **Existing Workspace Experts**: Tighten exposed prerequisites, boundaries, or verification standards; strip out any generic `task-worker` handoff rules accidentally duplicated inside experts.
   - **Temporary Owner Promotion**: For each temporary owner that performed smoothly and is reusable, ask explicitly whether to invoke `create-expert` to promote it into `<workspace-skills-dir>/expert-<slug>/SKILL.md`.
   - **Project-Level Environment Notes**: Propose syncing validated project tool or delivery conventions into the relevant workspace skill or project doc.
3. **Apply Approved Edits & Validate**: Apply only the items approved by the user (keeping skills concise and bloat-free); invoke `create-expert` for approved promotions; optionally run the workspace validator script and summarize final changes.

## References

- Four-axis maintenance checklist & proposal template: see [references/maintenance-checklist.md](references/maintenance-checklist.md)
