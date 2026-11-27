---
name: create-expert
description: Workspace-local domain expert authoring and promotion skill. Use when creating a new domain expert for the active project workspace or promoting a well-performing temporary owner during maintenance; inspects workspace conventions first and writes a layered expert-<slug>/SKILL.md into the current workspace's local skills directory.
disable-model-invocation: true
---

# Domain Expert Authoring & Promotion (`create-expert`)

This skill creates or promotes domain expert skills strictly inside the **current project workspace**, keeping project knowledge versioned with the repo and discoverable by cold-start sessions.

## Workspace Storage Rules

1. **Current Workspace Only**: Reuse an existing local skills directory in the active workspace (`.cursor/skills/` -> `.claude/skills/` -> `.agents/skills/` -> `.pi/skills/`, or an explicit `skills/` directory); if none exists, create the active harness's default local skills directory.
2. **Flat & Valid Naming**: Write to `<workspace-skills-dir>/expert-<slug>/SKILL.md` with matching frontmatter `name: expert-<slug>`. Omit `disable-model-invocation: true` so multi-Bot mounting auto-activates seamlessly, and use a narrow `description` ("Use only when acting as a delegated workflow node or expert Bot...") to avoid casual-chat misfires.
3. **Orthogonal & Concise**: Document domain methodology, prerequisites, verification evidence, and domain red lines only; **never duplicate generic `task-worker` handoff rules**. Keep body concise (~35–80 lines).

## Process

1. **Inspect Workspace First**: Read workspace docs, project configs, and existing `expert-*` skills before asking the user anything already visible in the repo:
   - **Promoting a temporary owner**: extract the temporary prompt and proven lessons from `.workflow-runs/<run-id>/`, stripping one-off task noise.
   - **Creating from scratch**: ask at most 1 concise round only for details not inferable from the repo (role focus, boundaries, typical host/delivery preference, red lines).
2. **Present Draft for Approval**: Generate the draft from [references/expert-skill-template.md](references/expert-skill-template.md) and display both content and target path; if it overlaps an existing workspace expert, suggest updating that expert instead.
3. **Write & Validate**: After approval, save the file and optionally run [scripts/validate-workspace-skills.py](scripts/validate-workspace-skills.py) (Windows fallback: [scripts/validate-workspace-skills.ps1](scripts/validate-workspace-skills.ps1)) to verify compliance.

## References & Scripts

- Expert `SKILL.md` template & quick user prompt: see [references/expert-skill-template.md](references/expert-skill-template.md)
- Cross-platform validator script (optional): [scripts/validate-workspace-skills.py](scripts/validate-workspace-skills.py) (Windows fallback: [scripts/validate-workspace-skills.ps1](scripts/validate-workspace-skills.ps1))
