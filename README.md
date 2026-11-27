# CueFlow

[![Validate Skills](https://github.com/IsleZh/CueFlow/actions/workflows/validate.yml/badge.svg)](https://github.com/IsleZh/CueFlow/actions/workflows/validate.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**English** | [简体中文](README.zh-CN.md)

**CueFlow** is a lightweight, domain-agnostic **multi-expert Agent Skill coordination protocol** (`v0.1`) that helps AI agents collaborate like a real engineering team—clear boundaries, dependency-ordered execution, and verified handoffs—without locking you into specific tools, hosts, or delivery channels.

> **Branches**: `main` ships the pure English edition of all skills; [`chinese`](https://github.com/IsleZh/CueFlow/tree/chinese) is the primary development branch shipping the Chinese edition.

---

## Core Design Philosophy

1. **Single Entry, Environment-Aware Asynchrony**: Converse through one main entry point. On multi-agent platforms supporting async nested dispatch, a background `orchestrator` drives execution while the main chat stays free; on single-controller coding harnesses, it adapts to lightweight main-session coordination plus concurrent subagents.
2. **Strict Single Responsibility**: Every node defines both **Owns** and **Not Owns**. Peer-to-peer private handoffs are forbidden—every deliverable returns to `orchestrator` for checklist verification before unlocking downstream nodes.
3. **Clear Flow, Serial + Parallel by Delivery Dependency**: Dependent steps run strictly in series (e.g. art production -> `orchestrator` review -> asset pipeline ingestion -> `orchestrator` review), while non-blocking tracks run in parallel (e.g. greybox logic development), converging for final integration and verification.
4. **On-Demand Workflows, Workspace-Local Evolution**: Never hand-maintain brittle process docs upfront. Draft workflows on demand, and store every created, promoted, crystallized, or maintained `expert-*` and `workflow-*` skill directly inside the active project workspace.

---

## Quick Start & 15-Second Walkthrough

### 15-Second Walkthrough

```text
You:   /workflow Build a new combat skill with art assets and in-engine verification.

Agent: [Blueprint drafted] -> .workflow-runs/20261127-combat-skill/blueprint.md
       - Track A (serial):   N1 Art Production -> orchestrator review -> N2 Asset Pipeline -> review
       - Track B (parallel): N3 Dev Greybox Logic -> orchestrator review
       - Merge (N2 + N3):    N4 Dev Final Integration & Engine Verification
       - Gap detected:       N1 has no local workspace expert yet (marked Pending)

       Choose how to proceed:
       1. Run workflow-review (expert gap prompt draft + reachability pre-flight check)
       2. Launch directly (attach pre-launch notes if needed; missing experts get
          auto-generated prompts wrapped with task-worker)

You:   2, use branch feat/fireball and skip formal art for this round (use greybox placeholder).

Agent: Updated blueprint -> initialized ledger.md -> dispatching N3 & N4...
       (After delivery) Done with evidence summary and retrospective.
       Tip: run /maintain-workflow-skill to refine workspace prompts or promote successful temp owners.
```

### 4 Everyday Commands

- **Start a new task or reuse a saved flow**: run `/workflow <goal or spec path>` → pick Option 1 (pre-flight review) or Option 2 (direct launch with optional pre-launch notes). When reusing a saved workflow, override experts verbally anytime or add "start directly".
- **Add a project expert**: run `/create-expert` (inspects the active workspace first and writes `expert-<slug>` locally).
- **Refine & save after a run**: manually run `/maintain-workflow-skill` to tune workspace prompts and confirm promoting successful temporary owners; run `/workflow-crystallizer` to save a proven dynamic flow as `workflow-<slug>`.
- **Not sure which skill to use / troubleshooting**: run `/workflow-help` or `/workflow-help <your situation>` (read-only guide; recommends a command and stops without running tasks).

---

## Installation

### Recommended: Let Your AI Agent Install It

Paste one line into your AI Agent (Cursor, Claude Code, Codex, Antigravity, etc.). The agent will read `INSTALL.md`, confirm your scope, install the skills, and run verification automatically:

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

See [INSTALL.md](INSTALL.md) for offline copy and multi-Bot setup.

---

## What It Does & How It Runs

### 1. Three-Layer Overview & Included Skills

```mermaid
flowchart TD
    subgraph L1["L1 General Protocol Kernel · 9 Core Skills"]
        WH["workflow-help · Read-only guide & troubleshooting"]
        WF["workflow · Main entry /workflow"]
        WB["workflow-builder · Requirement breakdown & blueprint"]
        WR["workflow-review · Expert gap check & reachability review"]
        TO["task-orchestrator · Scheduling hub & delivery review"]
        TW["task-worker · Thin wrapper for worker nodes"]
        MW["maintain-workflow-skill · Post-run maintenance & promotion"]
        CE["create-expert · Create or promote workspace experts"]
        WC["workflow-crystallizer · Save proven flows as workflow-*"]
    end

    subgraph L2["L2 Domain Expert Pool · expert-* (Project-Local + 3 Examples)"]
        E1["expert-art-production-lead"]
        E2["expert-asset-pipeline-lead"]
        E3["expert-dev-lead"]
        E4["More project experts..."]
    end

    subgraph L3["L3 Stable Workflows · workflow-* (Saved in Project Workspace)"]
        W1["workflow-meta-dev (example)"]
        W2["workflow-combat-dev (example)"]
    end

    WF --> WB
    WF -.->|"match saved flow"| L3
    WB -.->|"match experts"| L2
    WB --> WR
    TO -->|"dispatch with task-worker"| L2
    TO -.-> WC
    WC --> L3
    MW -.-> CE
    CE --> L2
```

| Skill | What It Does |
| :--- | :--- |
| `workflow` | `/workflow` entry: adapts to the active environment, gates scope, and routes the full lifecycle |
| `workflow-help` | `/workflow-help` read-only guide: answers questions, recommends skill chains, and troubleshoots |
| `workflow-builder` | Analyzes requirements, matches experts, drafts a dependency blueprint, and offers review vs. direct launch |
| `workflow-review` | Optional 2-phase pre-flight review: drafts prompts for missing experts and clears tool/handoff blockers |
| `task-orchestrator` | Central hub: maintains the progress ledger, schedules serial/parallel nodes, and verifies deliverables |
| `task-worker` | Thin wrapper for execution nodes: intake checks, ownership boundaries, externalized artifacts, concise receipts |
| `maintain-workflow-skill` | Manual post-run refinement of workspace workflows/experts and temporary-owner promotion |
| `create-expert` | Inspects the active workspace and creates or promotes `expert-<slug>` locally |
| `workflow-crystallizer` | Compiles a proven dynamic flow into a reusable workspace `workflow-<slug>` |
| 3 `expert-*` examples | Optional bundled game-dev expert examples (art production, asset pipeline, engineering) |

### 2. Real Collaboration Flow (Serial + Parallel + Gate Review)

Using a game feature as an example of dependency-driven collaboration:

```mermaid
flowchart LR
    Me["You (set goal / approve)"] <-->|"single entry"| Main["Main Entry Agent"]
    Main -->|"confirm or launch"| OR["orchestrator (schedules & reviews)"]
    OR -.->|"milestones / red lines / human handoff"| Main

    subgraph TrackA["Track A: Asset Line (dependent, serial)"]
        Art["Art Production Lead"] --> G1["orchestrator review"]
        G1 --> Pipe["Asset Pipeline Lead (audit & ingest)"]
        Pipe --> G2["orchestrator review"]
    end

    subgraph TrackB["Track B: Logic Line (independent, parallel)"]
        DevGray["Engineering Lead (greybox logic)"] --> G3["orchestrator review"]
    end

    subgraph Merge["Merge Phase (starts after A & B pass)"]
        Realize["Engineering Lead (integration + engine check)"] --> G4["orchestrator acceptance"]
        G4 --> Done["Delivery (maintain or crystallize)"]
    end

    OR --> Art
    OR --> DevGray
    G2 --> Realize
    G3 --> Realize
```

---

## Contributing & License

Contributions are welcome—see [CONTRIBUTING.md](CONTRIBUTING.md) and [CHANGELOG.md](CHANGELOG.md).

Released under the [MIT License](LICENSE).
