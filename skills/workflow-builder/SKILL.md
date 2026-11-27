---
name: workflow-builder
description: Workflow blueprint authoring skill. Use only inside an active /workflow flow or when the user explicitly asks to design a multi-node workflow blueprint; analyzes requirements, discovers workspace experts and compatibility patterns, drafts a dependency-ordered blueprint, and offers Option 1 (workflow-review) or Option 2 (direct launch).
---

# Workflow Blueprint Builder (`workflow-builder`)

This skill turns a concrete requirement into a **well-bounded, dependency-ordered workflow blueprint and writes it out first**, without executing business work or over-constraining the agents' tool choices.

## Authoring Steps

1. **Converge Requirements** (at most 1 concise follow-up round if critical inputs are missing): pin down the overall goal, final acceptance criteria, explicit Out of Scope, and key red lines.
2. **Discover Experts & Compatibility Hints**:
   - Scan the current workspace's local skills directory (`.cursor/skills/`, `.claude/skills/`, `.agents/skills/`, `.pi/skills/`, or `skills/`) for `expert-*` (plus any known persistent Bots), falling back to global baseline `expert-*` if absent; mark uncovered roles as `Pending` rather than forcing an ill-fitting expert.
   - Consult [references/assembly-patterns.md](references/assembly-patterns.md) as needed and record any essential parameters or delivery notes directly in the blueprint (same-host defaults to `.workflow-runs/<run-id>/artifacts/`).
3. **Design Topology & Resource Boundaries**:
   - Steps with upstream/downstream deliverable dependencies run strictly **in series**; independent tracks that do not contend for the same mutable resource (directory, auth session, interactive desktop, etc.) run **in parallel**; merge nodes list all required predecessors.
   - Specify per node: expert assignment, delivery/host note (omit if same-host default), `Owns`, `Not Owns`, dependencies, and required verification evidence.
4. **Draft Blueprint First, Then Present Two Options**: save to `<run-dir>/blueprint.md` (or output finalized in chat if file write is unavailable):

```markdown
## Workflow Blueprint: <Workflow Name>

### 1. Goal, Run Directory & Tier
- Goal / Final Acceptance Criteria / Out of Scope:
- Run Directory: `.workflow-runs/<run-id>/`
- Adaptation Tier: <L4 / L3 / L2 / L2b / L1> + key safeguards

### 2. Node Topology & Ownership Boundaries
- Orchestrator: follows `task-orchestrator`, reviews every delivery checklist before handoff

| Node | Expert Assignment | Delivery / Env Note | Owns | Not Owns | Dependencies | Deliverables & Verification Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| N1 | <expert-* / Pending> | <same-host default / note> | ... | ... | None | ... |
| N2 | <expert-* / Pending> | ... | ... | ... | N1 (approved by orchestrator) | ... |

### 3. Serial/Parallel Flow & Isolation
- Serial chains / Parallel tracks & merge conditions / Mutable-resource isolation / Retry cap (max 2 revisions per node)

### 4. Confirmation Red Lines
- Scope expansion, irreversible changes, merging to protected branches, production release, high-cost external actions, and outbound sends require user confirmation.
```

Stop after drafting and present two clear choices:
1. **Option 1: Run `workflow-review` (Two-Phase Pre-Flight Review)** — checks expert gaps (drafting ready-to-use temporary owner prompts) and runs a reachability pre-check before revising `blueprint.md` and launching.
2. **Option 2: Direct Launch** — auto-generates temporary owner prompts for any `Pending` nodes, injects `task-worker`, and starts immediately; **remind the user** they can attach any pre-launch notes right now (swapping an expert, supplying paths/params, skipping a node, or adding constraints).

## References

- General collaboration shapes & heterogeneous tool/delivery compatibility hints: see [references/assembly-patterns.md](references/assembly-patterns.md)
