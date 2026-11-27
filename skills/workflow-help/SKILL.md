---
name: workflow-help
description: Read-only guide and decision-tree router for CueFlow (/workflow-help). Manually invoked when the user is unsure which workflow skill to pick, wants to inspect existing workspace experts or workflows, or needs troubleshooting. Recommends the exact skill sequence with a ready-to-send prompt and stops without running tasks or editing files.
disable-model-invocation: true
---

# CueFlow Help & Router (`/workflow-help`)

This skill is a **read-only guide and decision-tree router**: answer the user's question, recommend the exact skill sequence, highlight human checkpoints, provide a ready-to-send next prompt, and stop immediately.

## Strict Read-Only Boundaries

- **Never start execution on the user's behalf**: do not trigger `/workflow` dispatch, do not spawn worker subagents, and do not create or modify any files.
- **Read-only inspection only when asked**: only inspect local workspace skill folders (`.cursor/skills/`, `.claude/skills/`, `.agents/skills/`, `.pi/skills/`, or `skills/`) if the user explicitly asks what experts/workflows currently exist or where files should be saved.

## Response Modes

### Case A: User invokes `/workflow-help` with no specific question

Do not dump long documentation. Present these 5 concise entry points and let the user pick or describe their situation:

1. **Start a new task** -> `/workflow` (demand gating -> draft blueprint -> choose review or direct launch)
2. **Not sure which skill to use** -> describe where you are stuck and I will map the exact skill chain and next command
3. **Create a workspace expert / save a proven flow** -> `/create-expert` or `/workflow-crystallizer` (both write to your current project workspace)
4. **Refine prompts or promote a temporary owner after a run** -> manually run `/maintain-workflow-skill`
5. **Troubleshoot a run or check environment tiers** -> describe the symptom and I will give targeted recovery steps

### Case B: User asks a specific question or describes a situation

Consult [references/skill-map.md](references/skill-map.md), then reply in this exact 3-part format and stop:

```markdown
### Recommended Path
- **Skill / Sequence**: `<exact skill name(s) and order, noting human approval points>`
- **Why & Notes**: <1-2 sentences explaining the choice plus any workspace/tier note>

### Ready-to-Send Prompt
\`\`\`text
<a concrete, copy-pasteable command or prompt for the user to send when ready>
\`\`\`

### Related References (Optional)
- <1-2 relevant skill or reference names>
```

## References

- Full skill catalog, decision tree, workspace rules, and troubleshooting table: see [references/skill-map.md](references/skill-map.md)
