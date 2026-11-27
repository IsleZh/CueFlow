# CueFlow

[![Validate Skills](https://github.com/IsleZh/CueFlow/actions/workflows/validate.yml/badge.svg)](https://github.com/IsleZh/CueFlow/actions/workflows/validate.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**English** | [简体中文](README.zh-CN.md)

A lightweight, domain-agnostic **multi-expert Agent Skill coordination protocol** (`v0.1`).

CueFlow focuses purely on **requirement decomposition, explicit ownership boundaries, dependency-aware scheduling, delivery verification, and workspace-local evolution**. It deliberately avoids locking you into specific tools, hosts, or delivery channels—whether your workflow uses local CLIs, APIs, browsers, desktop GUIs, cloud VMs, Git branches, or cloud drives, the protocol stays out of your way.

> **Branches**: `main` ships the **pure English edition** of all skills; [`chinese`](https://github.com/IsleZh/CueFlow/tree/chinese) is the primary development branch shipping the **Chinese edition** (changes are developed on `chinese` and synced back to `main`).

---

## Quick Install (Let Your AI Agent Do It)

Paste one line into your AI Agent (Cursor, Claude Code, Codex, Antigravity, GrokBot, Manus, etc.). The agent will read `INSTALL.md`, confirm your scope, install the skills, and run verification automatically:

```text
# Pure English edition (main branch)
Help me install CueFlow: https://github.com/IsleZh/CueFlow/blob/main/INSTALL.md

# Chinese edition (chinese branch)
帮我安装 CueFlow：https://github.com/IsleZh/CueFlow/blob/chinese/INSTALL.md
```

### CLI Quick Install (`skills` CLI)

```bash
# Recommended: install the 9 core protocol skills globally (-g; omit -g for current project only)
npx -y skills add IsleZh/CueFlow -g \
  --skill workflow \
  --skill workflow-help \
  --skill workflow-builder \
  --skill workflow-review \
  --skill task-orchestrator \
  --skill task-worker \
  --skill maintain-workflow-skill \
  --skill create-expert \
  --skill workflow-crystallizer \
  -y

# Or install all 12 skills (9 core + 3 optional game-dev expert examples)
npx -y skills add IsleZh/CueFlow -g --all -y
```

See [INSTALL.md](INSTALL.md) for offline/manual installation, multi-Bot setup, and verification commands.

---

## 15-Second Walkthrough

```text
You:   /workflow Build a new combat skill with art assets and in-engine verification.

Agent: [Tier: L3 Subagent Harness] Drafted blueprint -> .workflow-runs/20261127-combat-skill/blueprint.md
       - Track A (serial):   N1 Art Production -> orchestrator review -> N2 Asset Pipeline -> review
       - Track B (parallel): N3 Dev Greybox Logic -> orchestrator review
       - Merge (N2 + N3):    N4 Dev Final Integration & Engine Verification
       - Gap detected:       N1 has no local workspace expert yet (marked Pending)

       Choose how to proceed:
       1. Run workflow-review (expert gap prompt draft + 4-question reachability fog clearing)
       2. Launch directly (you may add pre-launch overrides/params; missing experts get
          auto-generated prompts wrapped with task-worker)

You:   2, use branch feat/fireball and skip formal art for this round (use greybox placeholder).

Agent: Updated blueprint -> initialized ledger.md -> dispatching N3 & N4...
       (After delivery) Done with evidence summary.
       Tip: run /maintain-workflow-skill to refine workspace prompts or promote successful temp owners.
```

---

## Core Design Philosophy

1. **Single Entry, Environment-Aware Asynchrony**: Always converse through one main entry point. On async multi-agent platforms (e.g. GrokBot, Manus), runs **L4 async dual-layer** (background `orchestrator` leads execution while the main chat stays free). On mainstream single-controller coding harnesses (Claude Code, Codex, Cursor), adapts cleanly to **L3** (lightweight main-session `orchestrator` + concurrent subagents, keeping heavy work out of the main context).
2. **Strict Single Responsibility**: Every node defines both **Owns** and **Not Owns**. Peer-to-peer messaging chaos is forbidden—every deliverable returns to `orchestrator` for checklist verification before unlocking downstream nodes.
3. **Clear Dependency Flow & Conflict-Free Parallelism**: Dependent steps run strictly in series; nodes that do not contend for the same mutable resource run in parallel. Artifacts pass as **downstream-accessible references** (local paths, Git commits, cloud-drive links, etc.) without hardcoding carriers.
4. **On-Demand Workflows, Workspace-Local Evolution**: Never hand-maintain brittle process docs upfront. Draft workflows on demand, and let every newly created, promoted, crystallized, or maintained `expert-*` / `workflow-*` skill live inside the **current project workspace**, with runtime ledgers isolated under `.workflow-runs/<run-id>/`.

---

## Repository Layout

All 12 skills sit flat under `skills/<skill-name>/SKILL.md` with 1:1 folder-to-`name` matching:
- **5 explicit entry & asset-mutating skills** set `disable-model-invocation: true` to prevent accidental triggers in casual chat.
- **7 internal stage, wrapper & expert skills** remain auto-invokable with narrow trigger descriptions so both Harness chaining and multi-Bot mounting work seamlessly.

```text
CueFlow/
├── README.md                                       # English overview (this file)
├── README.zh-CN.md                                 # Simplified Chinese overview
├── INSTALL.md                                      # Agent-facing installation guide
├── CONTRIBUTING.md
├── CHANGELOG.md
├── LICENSE                                         # MIT
├── .gitattributes
├── .gitignore
├── .github/workflows/validate.yml                  # CI skill compliance check
└── skills/
    ├── workflow-help/                              # [Read-Only Router] /workflow-help (guide & troubleshoot, never executes)
    ├── workflow/                                   # [Main Entry] /workflow (tier probe, run-dir init, demand routing)
    ├── workflow-builder/                           # [Design] Blueprint drafting with dependencies & two-option handoff
    ├── workflow-review/                            # [Optional Pre-Flight] Phase 1 expert gap + Phase 2 reachability fog clearing
    ├── task-orchestrator/                          # [Runtime Hub] Scheduling, ledger, 3-state verification, retry cap, human handoff
    ├── task-worker/                                # [Runtime Spoke] Thin wrapper auto-activated on dispatch orders
    ├── maintain-workflow-skill/                    # [Manual Maintenance] Refine workspace skills & promote temp owners
    ├── create-expert/                              # [Asset Authoring] Workspace-first expert creation & validation scripts
    ├── workflow-crystallizer/                      # [Crystallizer] Compile proven runs into workspace workflow-* skills
    ├── expert-art-production-lead/                 # [Optional Example] Art production expert
    ├── expert-asset-pipeline-lead/                 # [Optional Example] Asset pipeline expert
    └── expert-dev-lead/                            # [Optional Example] Engineering & integration expert
```

---

## End-to-End Flow

```mermaid
flowchart LR
    Help["/workflow-help (Read-only guide)"] -.-> Start
    Start["/workflow + Requirement"] --> Env["Probe Tier (L4 -> L1) + Route"]
    Env -->|"Matches workspace workflow-*"| Stable["Load Stable Workflow"]
    Env -->|"Small single step"| Light["Suggest Direct Execution"]
    Env -->|"Multi-node task"| Build["workflow-builder drafts blueprint.md"]

    Build --> Choice["Two-Option Choice"]
    Choice -->|"Option 1: Review"| Review["workflow-review: Expert Gaps + 4-Question Fog Check"]
    Choice -->|"Option 2: Direct Launch"| FastStart["Merge Overrides + Auto Temp-Owner + Inject task-worker"]

    Stable --> Exec["task-orchestrator executes & tracks ledger.md"]
    Review --> Exec
    FastStart --> Exec

    Exec --> Done["Deliver Evidence + Retrospective"]
    Done -.->|"Manual Maintenance"| Maintain["maintain-workflow-skill refines workspace skills"]
    Maintain -.->|"Promote Temp Owner"| CreateExp["create-expert writes workspace expert-*"]
    Done -.->|"Crystallize Flow"| Cryst["workflow-crystallizer writes workspace workflow-*"]
```

---

## Quick Start After Install

- **Not sure which skill to use?** Run `/workflow-help` or `/workflow-help <your situation>`.
- **Start a complex task:** Run `/workflow <goal or spec path>` → pick Option 1 (two-phase pre-flight review) or Option 2 (direct launch with optional pre-launch notes).
- **Add a project-specific expert:** Run `/create-expert` (inspects your current workspace first and writes to your local workspace skills directory).
- **Evolve after a run:** Run `/maintain-workflow-skill` to refine workspace prompts or promote a successful temporary owner; run `/workflow-crystallizer` to save a proven flow for reuse.

---

## Contributing & License

Contributions are welcome—see [CONTRIBUTING.md](CONTRIBUTING.md) and [CHANGELOG.md](CHANGELOG.md).

Released under the [MIT License](LICENSE).
