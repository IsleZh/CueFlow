# Global Progress Ledger & Retrospective Templates

## 1. Progress Ledger Template (Saved at `<workspace>/.workflow-runs/<YYYYMMDD-HHMM>-<slug>/ledger.md`)

```markdown
# Workflow Progress Ledger: <Workflow Name>

- **Run Directory**: `.workflow-runs/<run-id>/` (`blueprint.md`, `ledger.md`, `artifacts/`)
- **Goal**: <One-sentence goal>
- **Final Acceptance Criteria**: <Verifiable completion criteria>
- **Out of Scope**: <Explicit exclusions>
- **Adaptation Tier**: <L4 / L3 / L2 / L2b / L1>
- **Overall Status**: <In Progress / Awaiting Human Handoff / Awaiting Approval / Blocked / Completed>

## Node Ledger

| Node | Expert / Temp Owner | Delivery / Env Note | Dependencies | Revisions | Status | Artifact Reference (Local / Git SHA / Cloud Link) | Review Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| N1 | ... | Same-host / Git / Cloud | None | 0/2 | Approved | `.workflow-runs/<run-id>/artifacts/...` or `branch@sha` or link | Verified by orchestrator |
| N2 | ... | ... | N1 | 0/2 | In Progress | - | - |

## Key Decisions & Escalations
- <Timestamp>: <Decision / revision reason / user approval>
```

---

## 2. Retrospective Summary Template (Input for `maintain-workflow-skill` / `workflow-crystallizer`)

```markdown
## Run Retrospective: <Workflow Name>

- **Use Case**: <Typical characteristics of this recurring task>
- **Effective Topology**: <Serial chains, parallel tracks, and merge points>
- **Final Experts & Delivery Modes**:
  - N1: <expert-* / Bot / Temp Owner> (<delivery note>)
  - N2: ...
- **Temporary Owners Worth Promoting to `expert-*`**: <None / list roles and performance>
- **Effective Verification Criteria**: <Checks that caught real issues>
- **Lessons & Guardrails**: <Pitfalls to prevent next time>
- **Reusable Compatibility Notes**: <None / brief notes>
```
