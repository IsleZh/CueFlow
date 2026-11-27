# CueFlow 安装指南（中文版 · AI Agent 专用）

> 以下步骤面向 AI Agent 自动执行，安装 **CueFlow 中文版**（位于 `chinese` 分支）。如需纯英文版技能，请改用 `main` 分支的 [INSTALL.md](https://github.com/IsleZh/CueFlow/blob/main/INSTALL.md)。执行写入前仅做 1 轮极简提问，确认安装范围与安装内容即可。

- **Repository**: `https://github.com/IsleZh/CueFlow`
- **Branch**: `chinese`（中文版主开发分支）

---

## 前置检查

开始安装前先只读检查当前环境：

1. **识别当前宿主环境**：
   - **Coding Harness**：Cursor、Claude Code、Codex、OpenCode、Antigravity 等；
   - **多 Bot / 多智能体平台**：GrokBot、Manus 或其他按 Bot 挂载 Skill 的平台。
2. **检查可用工具**：探测本机是否具备 `npx`（Node.js）、`git` 以及 `python3` / `python`。

---

## Step 1：向用户确认两件事（1 轮极简确认）

若用户尚未明确，简短询问以下两项（均附推荐项）：

1. **安装范围**：
   - **全局安装（推荐）**：所有项目工作区都能直接使用 `/workflow`；
   - **当前项目工作区**：仅安装在当前项目仓库内。
2. **安装内容**：
   - **仅 9 个通用核心协议技能（推荐通用起步）**：`workflow`、`workflow-help`、`workflow-builder`、`workflow-review`、`task-orchestrator`、`task-worker`、`maintain-workflow-skill`、`create-expert`、`workflow-crystallizer`；
   - **全量 12 个技能**：9 个核心 + 3 个游戏研发领域专家样例（`expert-art-production-lead`、`expert-asset-pipeline-lead`、`expert-dev-lead`）。

---

## Step 2：按当前环境执行安装（中文版 `chinese` 分支）

### 方式 A：`skills` CLI 一键安装（具备 `npx` 时推荐）

全局安装保留 `-g`，仅装当前项目去掉 `-g`：

```bash
# 选项 1（推荐）：仅安装 9 个通用核心协议技能（中文版）
npx -y skills add https://github.com/IsleZh/CueFlow/tree/chinese -g \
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

# 选项 2：全量安装 12 个技能（中文版）
npx -y skills add https://github.com/IsleZh/CueFlow/tree/chinese -g --all -y
```

### 方式 B：Git 克隆 `chinese` 分支并复制（无 `npx` 或离线推荐）

先确定当前 Harness 对应的目标技能目录 `<TARGET_SKILLS_DIR>`：

| Harness / 工具 | 全局目录（推荐） | 当前项目目录 |
| :--- | :--- | :--- |
| **Cursor** | `~/.cursor/skills/` | `./.cursor/skills/` |
| **Claude Code** | `~/.claude/skills/` | `./.claude/skills/` |
| **Codex / OpenCode / Antigravity / 通用** | `~/.agents/skills/` | `./.agents/skills/` |

**macOS / Linux (Bash)：**
```bash
TMP_DIR="$(mktemp -d)"
git clone --depth 1 --branch chinese https://github.com/IsleZh/CueFlow.git "$TMP_DIR/CueFlow"
TARGET="<TARGET_SKILLS_DIR>"
mkdir -p "$TARGET"

# 核心 9 个（全量 12 个改为遍历 "$TMP_DIR/CueFlow/skills"/*）
for s in workflow workflow-help workflow-builder workflow-review task-orchestrator task-worker maintain-workflow-skill create-expert workflow-crystallizer; do
  cp -R "$TMP_DIR/CueFlow/skills/$s" "$TARGET/$s"
done
rm -rf "$TMP_DIR"
```

**Windows (PowerShell)：**
```powershell
$tmp    = Join-Path $env:TEMP ("CueFlow-" + [guid]::NewGuid().ToString('N'))
$target = "<TARGET_SKILLS_DIR>"
git clone --depth 1 --branch chinese https://github.com/IsleZh/CueFlow.git $tmp
New-Item -ItemType Directory -Path $target -Force | Out-Null

# 核心 9 个（全量 12 个追加 expert-art-production-lead, expert-asset-pipeline-lead, expert-dev-lead）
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

### 方式 C：多 Bot 平台（GrokBot / Manus 等）

按角色分别挂载 `chinese` 分支 `skills/<name>/SKILL.md`：
- **主入口 / 编排 Bot**：`workflow`、`workflow-help`、`workflow-builder`、`workflow-review`、`task-orchestrator`、`maintain-workflow-skill`、`create-expert`、`workflow-crystallizer`；
- **各领域专家 Bot**：`task-worker` + 对应领域 `expert-*` 技能（建议在专家 Bot 系统提示词补 1 句保底：`承接派工单时遵循 task-worker 与本专家技能`）。

---

## Step 3：配置项目 `.gitignore`（可选推荐）

运行时工作流台账落盘在 `<workspace>/.workflow-runs/`。若安装在某个业务项目内，征得用户同意后将 `.workflow-runs/` 追加到项目 `.gitignore`。

---

## Step 4：验证安装

运行自带跨平台校验脚本（退出码 `0` 且 `0 errors` 即通过）：

```bash
# 跨平台（macOS / Linux / Windows with Python 3）
python3 "<TARGET_SKILLS_DIR>/create-expert/scripts/validate-workspace-skills.py" "<TARGET_SKILLS_DIR>"
```

Windows 无 Python 3 时使用 PowerShell 备用：

```powershell
powershell -ExecutionPolicy Bypass -File "<TARGET_SKILLS_DIR>\create-expert\scripts\validate-workspace-skills.ps1" -TargetDir "<TARGET_SKILLS_DIR>"
```

校验通过后向用户汇报安装位置与技能清单，并告知可立即发送 **`/workflow-help`** 验活或 **`/workflow <需求>`** 开始使用。
