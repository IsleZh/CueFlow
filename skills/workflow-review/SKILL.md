---
name: workflow-review
description: Two-phase workflow pre-flight review skill (expert readiness + reachability fog clearing). Use only inside /workflow when the user selects Option 1 (workflow-review) or explicitly asks to review a blueprint. Phase 1 checks expert gaps and ownership boundaries while proactively drafting temporary owner prompts; Phase 2 probes tool, input, permission, and handoff reachability with low user cognitive load before revising the blueprint.
---

# Two-Phase Workflow Pre-Flight Review (`workflow-review`)

Follow **"scout and clear obstacles, do not build"**: Phase 1 ensures every node has a capable owner; Phase 2 clears the fog of war ahead of execution so hidden tool, permission, or handoff blockers do not derail the run.

> **Honest Expectation**: This is a pre-flight check only; real issues discovered during execution are handled dynamically by `orchestrator` based on runtime evidence.

## Phase 1: Expert Readiness & Structure Review

Read `<run-dir>/blueprint.md` and check each node:
1. **Expert Availability**: Confirm the assigned `expert-*` (current workspace first, baseline fallback) or persistent Bot actually exists and fits the node; mark missing or mismatched roles as an **Expert Gap**.
2. **Boundaries & Dependencies**: Verify every node defines both `Owns` and `Not Owns`, dependent steps run in series through `orchestrator`, and parallel nodes do not contend for the same mutable resource.
3. **Handling Expert Gaps**: Offer two choices (assign a temporary owner / adopt a temporary expert prompt) and **proactively draft ready-to-use temporary owner prompts** for every gap node using [references/temp-owner-template.md](references/temp-owner-template.md).

## Phase 2: Reachability Deep Pre-Flight Check (Clearing the Fog)

Audit every node against four questions (see [references/reachability-fog-checklist.md](references/reachability-fog-checklist.md)): **Are tools & invocation reachable? Are inputs & permissions ready? Can downstream access the handoff artifact? Can verification evidence actually be produced?**

Follow three low-cognitive-load rules:
1. **Probe silently before asking**: Use native read-only inspection on local configs/environment or send a lightweight read-only check to remote nodes; fill confirmed facts directly into `blueprint.md` without bothering the user.
2. **Three-tier triage**: 🔴 **Hard Blocker** (cannot succeed unless resolved), 🟡 **High Friction** (runs poorly or painfully), 🌫️ **Downstream Fog** (depends on upstream output; recorded as a runtime watchpoint for `orchestrator`).
3. **Bring options, not bare problems**: For each 🔴/🟡 item, propose 2–3 low-effort fixes with a recommended default (supply missing config / switch to available alternative / degrade to placeholder or human fallback) so one brief reply clears the board.

## Wrap-Up

Present Phase 1 and Phase 2 findings together in one concise pass. Once the user decides, revise `<run-dir>/blueprint.md`, remind them they may add any final pre-launch notes, and hand off to `task-orchestrator`.

## References

- Temporary owner prompt template: see [references/temp-owner-template.md](references/temp-owner-template.md)
- Four-question reachability checklist & low-load report template: see [references/reachability-fog-checklist.md](references/reachability-fog-checklist.md)
