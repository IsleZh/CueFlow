# Reachability Pre-Flight Checklist (Four-Question Fog Clearing)

Reference for `workflow-review` Phase 2. Clear obvious execution friction before launch while keeping user cognitive load minimal.

## 1. Probe Silently Before Asking

Use the active environment's native read-only capabilities (without assuming a fixed OS or tool list):
- **Local nodes**: inspect workspace docs/configs and verify required commands, directories, permissions, or env var presence (**never print secret values**);
- **Remote host nodes**: send a lightweight read-only preflight check to confirm liveness, tool availability, and cross-host handoff access.

Fill confirmed facts straight into `blueprint.md` instead of asking the user.

## 2. Four Reachability Questions (Per Node)

1. **Tools & Invocation**: Is the required execution tool explicitly named and actually invokable in the target environment?
2. **Inputs & Permissions**: Are source inputs, upstream deliverables, network access, credentials, and permissions in place with no hidden gaps?
3. **Handoff Carrier**: Are same-host paths clear, or is a downstream-accessible carrier agreed for cross-host handoffs (such as a Git branch, cloud-drive folder, or shared URL)?
4. **Verifiability**: Can the required verification evidence actually be produced, or should an honest fallback verification method be agreed upfront?

## 3. Low-Load Combined Pre-Flight Report Template

```markdown
## Pre-Flight Review Report (Phase 1: Experts & Structure + Phase 2: Reachability)

### Auto-Probed & Filled (No Action Needed)
- <Brief summary of confirmed facts already merged into blueprint.md>

### 🔴 Hard Blockers (Must Resolve to Succeed — Pick One)
1. **Node <Nx> (<brief blocker description>)**
   - **Option A (Recommended)**: <Lowest-friction viable path>
   - **Option B**: <Provide the missing path, invocation method, or delivery channel>
   - **Option C (Degrade)**: <Proceed with placeholder/alternative or assign human fallback>

### 🟡 High-Friction Items (Optional Quick Optimization)
- **Node <Ny>**: <Friction summary> -> **Suggestion**: <One-sentence optimization>

### 🌫️ Downstream Dynamic Fog (Handled Dynamically by `orchestrator` at Runtime)
- <Unknowns that depend on upstream output and cannot be settled upfront>

(If Phase 1 found expert gaps, attach the corresponding temporary owner prompt drafts here.)

Reply briefly by item number (e.g. "1A, accept all suggestions") and I will update `blueprint.md` immediately.
```
