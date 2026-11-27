# CueFlow Installation Guide (For AI Agents)

> The following steps are designed for AI Agents to execute automatically to install the **English edition (`main` branch)** of CueFlow. For the Chinese skill edition, use the `chinese` branch guide: `https://github.com/IsleZh/CueFlow/blob/chinese/INSTALL.md`. Ask the user 1 brief confirmation question for scope and skill selection before writing files.

- **Repository**: `https://github.com/IsleZh/CueFlow`
- **Branch**: `main` (Pure English release branch)

---

## Prerequisites

Inspect the current environment read-only before running commands:

1. **Identify the host environment**:
   - **Coding Harness**: Cursor, Claude Code, Codex, OpenCode, Antigravity, etc.
   - **Multi-Bot / Multi-Agent Platform**: GrokBot, Manus, or platforms where skills are mounted per Bot.
2. **Check available tools**: detect whether `npx` (Node.js), `git`, and `python3` / `python` are installed.

---

## Step 1: Confirm Two Choices With the User (1 Turn)

If the user has not already specified, briefly ask them to pick:

1. **Install Scope**:
   - **Global (Recommended)**: available across all project workspaces.
   - **Current Workspace**: installed only in the active repository.
2. **Skill Selection**:
   - **Core 9 protocol skills (Recommended)**: `workflow`, `workflow-help`, `workflow-builder`, `workflow-review`, `task-orchestrator`, `task-worker`, `maintain-workflow-skill`, `create-expert`, `workflow-crystallizer`.
   - **All 12 skills**: Core 9 + 3 optional game-dev expert examples (`expert-art-production-lead`, `expert-asset-pipeline-lead`, `expert-dev-lead`).

---

## Step 2: Install Skills (Pick the Best Method for the Environment)

### Method A: `skills` CLI (Recommended when `npx` is available)

Keep `-g` for global install; omit `-g` for current project workspace:

```bash
# Option 1 (Recommended): Core 9 protocol skills (English edition)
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

# Option 2: All 12 skills (including 3 game-dev expert examples)
npx -y skills add IsleZh/CueFlow -g --all -y
```

### Method B: Direct Git Clone + Copy (When `npx` is unavailable or offline)

Target skill directory `<TARGET_SKILLS_DIR>` by Harness:

| Harness / Tool | Global (Recommended) | Current Project |
| :--- | :--- | :--- |
| **Cursor** | `~/.cursor/skills/` | `./.cursor/skills/` |
| **Claude Code** | `~/.claude/skills/` | `./.claude/skills/` |
| **Codex / OpenCode / Antigravity / Generic** | `~/.agents/skills/` | `./.agents/skills/` |

Clone `https://github.com/IsleZh/CueFlow.git` (`main` branch) into a temporary directory and copy selected skill folders into `<TARGET_SKILLS_DIR>`:

**macOS / Linux (Bash):**
```bash
TMP_DIR="$(mktemp -d)"
git clone --depth 1 --branch main https://github.com/IsleZh/CueFlow.git "$TMP_DIR/CueFlow"
TARGET="<TARGET_SKILLS_DIR>"
mkdir -p "$TARGET"

# Core 9 (for all 12, loop over "$TMP_DIR/CueFlow/skills"/*)
for s in workflow workflow-help workflow-builder workflow-review task-orchestrator task-worker maintain-workflow-skill create-expert workflow-crystallizer; do
  cp -R "$TMP_DIR/CueFlow/skills/$s" "$TARGET/$s"
done
rm -rf "$TMP_DIR"
```

**Windows (PowerShell):**
```powershell
$tmp    = Join-Path $env:TEMP ("CueFlow-" + [guid]::NewGuid().ToString('N'))
$target = "<TARGET_SKILLS_DIR>"
git clone --depth 1 --branch main https://github.com/IsleZh/CueFlow.git $tmp
New-Item -ItemType Directory -Path $target -Force | Out-Null

# Core 9 (for all 12, add expert-art-production-lead, expert-asset-pipeline-lead, expert-dev-lead)
$skills = @(
  'workflow','workflow-help','workflow-builder','workflow-review',
  'task-orchestrator','task-worker','maintain-workflow-skill',
  'create-expert','workflow-crystallizer'
)
foreach ($s in $skills) {
  Copy-Item -Path (Join-Path "$tmp\skills" $s) -Destination (Join-Path $target $s) -Recurse -Force
}
Remove-Item -Path $tmp -Recurse -Force
```

### Method C: Multi-Bot Platforms (GrokBot / Manus, etc.)

Mount `skills/<name>/SKILL.md` by role:
- **Main / Orchestrator Bot**: `workflow`, `workflow-help`, `workflow-builder`, `workflow-review`, `task-orchestrator`, `maintain-workflow-skill`, `create-expert`, `workflow-crystallizer`.
- **Domain Expert Bots**: `task-worker` + corresponding `expert-*` skill (recommended 1-line fallback in expert Bot system prompt: `When handling delegated workflow tasks, follow task-worker and this domain expert skill.`).

---

## Step 3: Add `.workflow-runs/` to `.gitignore` (Recommended)

Workflow runtime ledgers and artifacts are written to `<workspace>/.workflow-runs/`. If installing inside a project repository, ask the user before appending `.workflow-runs/` to `.gitignore`.

---

## Step 4: Verify Installation

Run the bundled cross-platform validator (expect exit code `0` and `0 errors`):

```bash
# Cross-platform (macOS / Linux / Windows with Python 3)
python3 "<TARGET_SKILLS_DIR>/create-expert/scripts/validate-workspace-skills.py" "<TARGET_SKILLS_DIR>"
```

On Windows without Python 3, use the PowerShell fallback:

```powershell
powershell -ExecutionPolicy Bypass -File "<TARGET_SKILLS_DIR>\create-expert\scripts\validate-workspace-skills.ps1" -TargetDir "<TARGET_SKILLS_DIR>"
```

Once verified, report the target path and installed skill list to the user, and tell them they can immediately try **`/workflow-help`** to verify activation or **`/workflow <requirement>`** to begin.
