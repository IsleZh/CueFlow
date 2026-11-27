# Workspace Maintenance Checklist & Proposal Template

Reference for `maintain-workflow-skill`, scoped strictly to the **current project workspace**.

## Diagnostic Checklist

### A. Workspace Workflows (`<workspace-skills-dir>/workflow-*`)
- [ ] Did node dependencies match real execution order without premature dispatch?
- [ ] Were mutable-resource isolation rules clear enough to avoid conflicts?
- [ ] Should any missed check or battle-tested guardrail be added?
- [ ] Was this a brand-new proven flow worth compiling via `workflow-crystallizer`?

### B. Workspace Experts (`<workspace-skills-dir>/expert-*`)
- [ ] Did any expert drift out of bounds, requiring tighter boundary notes?
- [ ] Were any key workspace paths, commands, prerequisites, or three-state evidence rules missing?
- [ ] Were generic `task-worker` handoff rules duplicated inside the expert (if so, strip them)?

### C. Temporary Owner Promotion
- [ ] Were any temporary owners used (from `workflow-review` or Option 2 auto-generation)?
- [ ] Did any perform reliably enough to reuse in future project tasks?
- [ ] If yes, propose promoting to `<workspace-skills-dir>/expert-<slug>/SKILL.md` via `create-expert`.

### D. Project Tooling & Delivery Conventions
- [ ] Should any newly validated command, parameter, or delivery convention be documented in the workspace?

---

## Maintenance Proposal Template

```markdown
## Workspace Workflow & Expert Maintenance Proposal

- **Detected Workspace Skills Directory**: `<e.g. .cursor/skills/ or .claude/skills/ or .agents/skills/>`

### 1. Existing Workflow Refinements
- <None / target file + proposed edit + evidence from this run>

### 2. Existing Expert Refinements
- <None / target file + proposed edit + evidence from this run>

### 3. Temporary Owner Promotion Confirmation
- **<Temporary Role Name>** (Node `<Nx>`, performance: <brief summary>): promote via `create-expert` to `<workspace-skills-dir>/expert-<slug>/SKILL.md`?

### 4. Project Convention Updates
- <None / concise proposed update>

Reply with the item numbers to approve (or adjust), and I will apply them to the current workspace.
```
