# Contributing to CueFlow

Thank you for your interest in improving **CueFlow**!

## Branching Model

- **`chinese`** — Primary development branch containing the **Chinese edition** of all skills and references. All new features and prompt refinements are developed here first.
- **`main`** — Default public release branch containing the **pure English edition** of all skills and references, synced from `chinese` after translation and validation.

## Design Boundaries

CueFlow is intentionally designed as a **thin, domain-agnostic coordination protocol**. Before opening a pull request, please keep these boundaries in mind:

1. **Keep core skills tool- and host-agnostic**: Do not hardcode concrete external tools, specific desktop setups, or vendor-specific delivery mechanics into core `SKILL.md` files. Keep core prompts concise (ideally under 60 lines; strictly under 500 lines) and push optional detail to one-level `references/`.
2. **Respect trigger tiers**:
   - Entry & asset-mutating skills (`workflow`, `workflow-help`, `maintain-workflow-skill`, `create-expert`, `workflow-crystallizer`) keep `disable-model-invocation: true`.
   - Internal stages, `task-worker`, and `expert-*` skills omit `disable-model-invocation: true` and rely on narrow, explicit trigger descriptions so they work in both multi-Bot and Harness environments.
3. **1:1 folder and skill naming**: Every skill must live at `skills/<skill-name>/SKILL.md` with frontmatter `name: <skill-name>` matching `^[a-z0-9-]+$`.

## Local Validation

Run the cross-platform validator before submitting a PR:

```bash
python3 skills/create-expert/scripts/validate-workspace-skills.py skills
```

On Windows PowerShell, you can also run:

```powershell
powershell -ExecutionPolicy Bypass -File skills\create-expert\scripts\validate-workspace-skills.ps1 -TargetDir skills
```

Pull requests targeting `main` or `chinese` automatically run this validation via GitHub Actions.
