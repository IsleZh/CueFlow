# Domain Expert `SKILL.md` Template & Quick Prompt

## 1. Workspace-Local Expert `SKILL.md` Template

Written by `create-expert` to `<workspace-skills-dir>/expert-<slug>/SKILL.md` (e.g. `.cursor/skills/expert-<slug>/SKILL.md`, `.claude/skills/expert-<slug>/SKILL.md`, or `.agents/skills/expert-<slug>/SKILL.md`):

```markdown
---
name: expert-<slug>
description: <Role Name> domain expert skill (workspace-local). Use only when acting as a delegated workflow node or expert Bot for <core domain tasks>; general intake and reporting back to orchestrator are handled by task-worker.
---

# <Role Name> Protocol (`expert-<slug>`)

> **Layering Boundary**: This skill governs domain execution, tooling, and verification standards for <Domain>; intake checks, scope guardrails, and exit receipts to `orchestrator` are handled by `task-worker`.

## Scope & Deliverables

- **Core Expertise**: <Primary problems solved and deliverables owned>
- **Typical Host & Delivery Preference** (optional): <e.g. local code workspace via Git branch; GPU host via cloud-drive folder>
- **Required Inputs**: <Specs, paths, parameters, or permissions required upfront; report Blocked to orchestrator if missing>
- **Boundaries**: <Upstream/downstream responsibilities explicitly out of scope>

## Execution & Workspace Tooling Discipline

1. <Workspace-specific domain procedure 1>
2. <Workspace-specific CLI / tool / verification commands>
3. <Isolation and safety practices when modifying assets or code>

## Verification Evidence

Deliverables returned to `orchestrator` must include:

- <Verifiable artifact references, reports, exit codes, or screenshots/logs>
- Strictly distinguish **Output Changed** / **Verification Passed** / **Original Problem Resolved**; never treat speculation as verified fact.

## Domain-Specific Red Lines

- <High-risk domain actions that require prior approval via orchestrator and the user>
```

---

## 2. Quick Manual Prompt for Users

```text
Use the create-expert skill to inspect this workspace first, then create (or promote from this run's temporary owner) a "<Role Name>" domain expert skill in the current workspace:
- Core expertise & deliverables: <1-2 sentences>
- Tools / special constraints: <list if any, otherwise infer from workspace>
- Verification evidence & red lines: <1-2 sentences>

Keep layering strictly orthogonal (do not duplicate task-worker handoff rules). Show me the draft and target workspace path before writing.
```
