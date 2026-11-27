# Multi-Agent & Harness Adaptation Guide

When `/workflow` starts, probe the active runtime and pick the highest available tier. Record the chosen tier and its key guardrails directly in `blueprint.md` so `task-orchestrator` executes self-contained.

| Tier | Typical Environment | Execution Shape | Key Safeguards |
| :--- | :--- | :--- | :--- |
| **L4 Async Dual-Layer Multi-Agent** | **GrokBot, Manus**, and multi-agent platforms supporting async nested dispatch | Main entry handles alignment and summaries only; a background `orchestrator` runs independently and dispatches expert nodes while main chat stays free | Each run uses an isolated `.workflow-runs/<run-id>/`; externalize large outputs and pass references |
| **L3 Single-Controller Subagent (Coding Harness Default)** | Claude Code, Codex, Cursor, and single-controller coding harnesses | Main session acts as lightweight `orchestrator`, spawning isolated parallel/serial subagents and persisting state in `ledger.md` | **Main session must not perform heavy codebase searches or bulk file reads directly**; delegate heavy work to subagents; attach at most 1 primary expert + `task-worker` per subagent |
| **L2 Peer Team / Swarm** | Shared task board + direct peer messaging (e.g. Agent Teams) | Main session acts as Team Lead / `orchestrator`, locking task dependencies on the shared board | Explicitly forbid peers from handing off past `orchestrator`; require return for review before unlocking downstream tasks |
| **L2b Multi-Bot Collaboration** | Persistent external domain Bots | Main / `orchestrator` Bot runs coordination; expert Bots mount `expert-*` + `task-worker` | Route all deliverables back to `orchestrator` Bot; translate inputs/outputs for black-box Bots without rewriting their internal flows |
| **L1 Single-Agent Fallback** | Single chat window with no subagents or external Bots | Switch roles per node sequentially within one session, persisting stage outputs and switching back to `orchestrator` perspective for independent evidence review | Explicitly declare the active expert, `Owns`, and `Not Owns` before each node; never merge multiple nodes into one unverified pass |

## Non-Negotiable Invariants Across Every Tier

1. **No Unassigned Nodes**: Every node must bind an existing expert or a complete temporary owner prompt wrapped with `task-worker`.
2. **Checklist & Three-State Evidence at Every Step**: Never conflate **Output Changed**, **Verification Passed**, and **Original Problem Resolved**.
3. **Human Confirmation on High-Risk Red Lines**: Scope expansion, irreversible changes, merging to protected branches, production releases, high-cost external actions, and external outbound sends always require explicit user approval.
