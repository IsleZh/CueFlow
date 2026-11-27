# Changelog

All notable changes to **CueFlow** will be documented in this file.

## [v0.1] - 2026-11-27

### Added
- **9 Core Protocol Skills** under `skills/`:
  - `workflow` — Main entry router (`/workflow`) with environment tier detection (L4 → L1), `.workflow-runs/<run-id>/` isolation, and two-option launch flow.
  - `workflow-help` — Read-only guide and decision-tree router (`/workflow-help`) that recommends and stops without running tasks.
  - `workflow-builder` — Requirement decomposition, dependency topology drafting, and blueprint authoring.
  - `workflow-review` — Two-phase pre-flight review (Phase 1: expert gap check & ready-to-use temporary owner prompt draft; Phase 2: four-question reachability fog-of-war clearing).
  - `task-orchestrator` — Hub-and-Spoke coordinator with ledger maintenance, resource-conflict isolation, three-state evidence verification, retry circuit breaker (max 2), and `Awaiting Human Handoff`.
  - `task-worker` — Thin wrapper protocol preserving native expert methods while enforcing boundary checks, externalized artifact references, and concise delivery receipts.
  - `maintain-workflow-skill` — Manual post-run maintenance for workspace-local workflows/experts and temporary-owner promotion.
  - `create-expert` — Workspace-first expert authoring and promotion with cross-platform validation scripts (`validate-workspace-skills.py` & `.ps1`).
  - `workflow-crystallizer` — Compiler for crystallizing battle-tested dynamic flows into reusable workspace-local `workflow-<slug>` skills.
- **3 Optional Game-Dev Expert Examples**: `expert-art-production-lead`, `expert-asset-pipeline-lead`, and `expert-dev-lead`.
- **Dual-Branch Bilingual Maintenance**: `main` ships the pure English edition; `chinese` serves as the primary development branch shipping the Chinese edition.
- **Agent-Facing Installation Guide** (`INSTALL.md`), bilingual READMEs (`README.md` & `README.zh-CN.md`), MIT License, and GitHub Actions skill validation CI on both `main` and `chinese`.
