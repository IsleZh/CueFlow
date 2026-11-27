---
name: workflow
description: Main entry router for multi-expert workflows (/workflow). Use when explicitly invoked via /workflow to drive complex multi-step tasks; probes the host environment tier, initializes an isolated run directory, decides whether multi-node orchestration is warranted, and chains downstream planning, review, execution, and maintenance skills.
disable-model-invocation: true
---

# Multi-Expert Workflow Entry Router (`/workflow`)

This skill is the single entry router for the CueFlow general coordination protocol. It handles **environment tier probing, demand gating, and phase routing** without imposing specific tools, hosts, or delivery channels.

## Core Principles

1. **Single Entry, Environment-Aware Asynchrony**: Converse through one main entry point. On multi-agent platforms supporting async nested dispatch (e.g. GrokBot, Manus), run **L4 async dual-layer** (background `orchestrator` leads execution while the main chat stays free). On mainstream single-controller coding harnesses, adapt to **L3** (lightweight main-session `orchestrator` + concurrent subagents).
2. **Strict Single Responsibility, Hub Verification**: Every node declares `Owns` and `Not Owns`. Peer-to-peer handoffs are forbidden—every deliverable returns to `orchestrator` for checklist review before unlocking downstream nodes.
3. **Dependency Flow & Resource Conflict Isolation**: Dependent steps run strictly in series; nodes that do not contend for the same mutable resource run in parallel.
4. **On-Demand Workflows, Workspace-Local Evolution**: Every created, promoted, crystallized, or maintained `expert-*` and `workflow-*` skill lives inside the current project workspace's local skills directory.

## Execution Flow

1. **Probe Environment Tier**: Select the highest supported tier (L4 / L3 / L2 / L2b / L1) via [references/harness-adaptation.md](references/harness-adaptation.md), state it in one sentence, and record it in `blueprint.md`.
2. **Gate Demand & Route**:
   - If no goal was given, ask briefly for the target outcome, acceptance criteria, and out-of-scope boundaries; for pure usage questions, suggest `/workflow-help`.
   - Scan the current workspace's local skills directory for `workflow-*` first: if matched, load that stable workflow (supporting verbal overrides) and follow its pre-flight confirmation gate.
   - For small single-step tasks, recommend direct lightweight execution; for multi-stage complex tasks, proceed to planning.
3. **Draft Blueprint & Two-Option Launch**:
   - Allocate an isolated run directory `<workspace>/.workflow-runs/<YYYYMMDD-HHMM>-<slug>/` (storing `blueprint.md`, `ledger.md`, and `artifacts/`; remind the user to add `.workflow-runs/` to `.gitignore` on first creation).
   - Invoke `workflow-builder` to draft `blueprint.md` first, then present two choices:
     - **Option 1: `workflow-review` two-phase pre-flight review** (check expert gaps with ready-to-use temporary owner prompt drafts + four-question reachability fog clearing -> revise blueprint before launch).
     - **Option 2: Direct launch** (remind the user they can attach pre-launch notes/overrides now -> merge into blueprint, let `task-orchestrator` auto-fill missing temporary owner prompts wrapped with `task-worker`, and start immediately).
   - If the user already said "start directly" upfront, draft `blueprint.md` and proceed immediately via Option 2.
4. **Execute & Wrap Up**: Hand off to `task-orchestrator` (+ `task-worker`) to drive execution and maintain `ledger.md`. Upon final delivery, output a concise retrospective and note that the user can manually run `maintain-workflow-skill` to refine workspace prompts / promote successful temporary owners, or `workflow-crystallizer` to save a newly proven flow.

## References

- Multi-agent and harness tier adaptation guide: see [references/harness-adaptation.md](references/harness-adaptation.md)
