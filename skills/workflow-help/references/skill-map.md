# CueFlow Skill Map, Decision Tree & Troubleshooting

## 1. Skill Catalog (Flat Layout; Entry & Asset-Mutating Skills Locked Manual-Only)

| Skill | Trigger | Purpose | Key Checkpoint |
| :--- | :--- | :--- | :--- |
| `workflow-help` | Manual `/workflow-help` | Read-only guide, routing decision tree, ready-to-send prompts, troubleshooting | Recommends and stops; never executes |
| `workflow` | Manual `/workflow` | Main entry: probe tier (L4 -> L1), init run dir, gate demand, route | Pick Option 1 or Option 2 after blueprint |
| `workflow-builder` | Chained by `/workflow` or explicit | Decompose dependencies & boundaries, draft `blueprint.md`, offer two options | User chooses review or direct launch |
| `workflow-review` | Option 1 or explicit | Two-phase pre-flight review: expert gaps + 4-question reachability fog clearing | Lightweight choices on hard blockers only |
| `task-orchestrator` | Chained on launch | Hub coordinator (`orchestrator`): fill temp owners, ledger, scheduling, verification (max 2 retries) | Escalates on red lines, human handoff, or 3rd failure |
| `task-worker` | Auto-activated on dispatch | Thin wrapper: intake check, boundaries, externalized artifact refs, concise receipt | Stops on scope creep or red lines |
| `maintain-workflow-skill` | Manual only | Review run artifacts, refine workspace `workflow-*`/`expert-*`, confirm temp-owner promotion | Presents 4-axis proposal; edits only after approval |
| `create-expert` | Manual or maintenance | Inspect workspace first; create or promote `expert-<slug>` into current workspace | User reviews draft & target path before write |
| `workflow-crystallizer` | Manual after proven run | Compile a proven dynamic run into a workspace-local `workflow-<slug>` | User reviews draft before write |

## 2. Situation Decision Tree

- **"I have a rough idea and don't know if it needs a workflow"** -> `/workflow` (Step 1 decides direct execution vs. multi-node orchestration).
- **"I want to catch missing experts, tools, or handoff blockers before starting"** -> `/workflow` -> pick **Option 1 (`workflow-review`)**.
- **"The blueprint looks good and I'm in a hurry"** -> `/workflow` -> pick **Option 2 (Direct Launch)** and attach any pre-launch notes; missing experts get auto-generated prompts wrapped with `task-worker`.
- **"Reuse a stable workflow saved in this repo"** -> `/workflow` naming that `workflow-*` (verbal overrides supported; add "start directly" to skip pre-flight confirmation).
- **"Add a new domain expert for this project"** -> `/create-expert` (inspects current workspace first, writes locally).
- **"A run just finished; I want to tune prompts or promote a great temporary owner"** -> manually run `/maintain-workflow-skill`.
- **"This newly proven flow should be reusable long-term"** -> `/workflow-crystallizer`.

## 3. Directory Conventions

- **Workspace-Local Skills** (all creation, promotion, crystallization, and maintenance happen inside the active project workspace): reuse `.cursor/skills/` -> `.claude/skills/` -> `.agents/skills/` -> `.pi/skills/` (or explicit `skills/`); flat naming `expert-<slug>/SKILL.md` and `workflow-<slug>/SKILL.md`.
- **Runtime Isolation Directory**: each run owns `<workspace>/.workflow-runs/<YYYYMMDD-HHMM>-<slug>/{blueprint.md, ledger.md, artifacts/}` (add `.workflow-runs/` to `.gitignore`).

## 4. Troubleshooting

| Symptom | Likely Cause | Fix |
| :--- | :--- | :--- |
| Main chat cannot keep conversing freely during a long run | L4 async dual-layer targets multi-agent platforms (GrokBot/Manus); single-controller coding harnesses default to L3 | Expected adaptation: under L3, main session delegates all heavy work to concurrent subagents and persists state to `ledger.md` |
| An expert edited files outside its scope | `Not Owns` or mutable-resource isolation was too vague | Have `orchestrator` return for revision (max 2); afterward tighten boundaries with `/maintain-workflow-skill` |
| Mid-run block due to missing tool or handoff path | Reachability pre-flight review was skipped | Have `orchestrator` run a quick local probe and offer hot-degradation choices; pick Option 1 next time |
| Blocked on login, verification, approval, or manual step | Automation cannot cross human gates or red lines | Keep state intact and mark `Awaiting Human Handoff`; resume in place once completed |
| Newly created expert or workflow is not discovered | Saved outside the active harness's skill directory or name mismatch | Run `validate-workspace-skills.py` (or `.ps1`) to verify location and frontmatter |
