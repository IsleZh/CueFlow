---
name: create-expert
description: 当前工作区领域专家 Skill 创建与转正技能。当用户希望在当前工作区新建专家，或在维护阶段确认把顺利的临时负责人升级为正式专家时启用。先调研当前工作区约定与工具，再按正交分层落盘到当前工作区本地技能目录（expert-<slug>/SKILL.md）。
disable-model-invocation: true
---

# 领域专家创建与转正（Create Expert）

本技能负责在**当前项目工作区**内创建或转正领域专家 Skill，使其随项目演进并被冷启动会话自动发现。

## 当前工作区落盘约定

1. **只写当前工作区**：优先复用当前工作区已有本地技能目录（`.cursor/skills/` -> `.claude/skills/` -> `.agents/skills/` -> `.pi/skills/`，兼容显式约定的 `skills/`）；若尚无目录则按当前 Harness 默认创建。
2. **平铺合规**：落盘为 `<workspace-skills-dir>/expert-<slug>/SKILL.md`，目录名与 frontmatter `name` 严格一致为 `expert-<slug>`；不设 `disable-model-invocation: true`（保证多 Bot 挂载后可自动启用），但 `description` 必须写明「仅在作为工作流受委派节点或专家 Bot 承接对应任务时启用」防平时误触发。
3. **正交精炼**：只写该领域的专业方法论、必备输入、验证标准与领域红线；**不重复抄写 `task-worker` 通用交接协议**，正文保持精简（约 35～80 行）。

## 执行流程

1. **先调研当前工作区再问人**：先只读查看工作区文档、工程配置与已有 `expert-*`（不反问仓库里已有信息）；
   - **临时负责人转正**：直接从本次运行目录提取临时提示词与实战经验，剥离一次性噪音；
   - **从零新建**：仅对工作区无法推断的项追问最多 1 轮（定位、边界、偏好交付/环境、红线）。
2. **展示草稿确认**：按 [references/expert-skill-template.md](references/expert-skill-template.md) 生成草稿，连同目标路径展示审阅；若与既有专家重叠则提示改走维护更新。
3. **落盘并校验**：获确认后写入文件，在命令行环境下可运行 [scripts/validate-workspace-skills.py](scripts/validate-workspace-skills.py)（Windows 无 Python 时可用 [scripts/validate-workspace-skills.ps1](scripts/validate-workspace-skills.ps1)）做合规体检。

## 参考资料与脚本

- 专家 `SKILL.md` 模板与极简调用提示词：见 [references/expert-skill-template.md](references/expert-skill-template.md)
- 跨平台工作区技能体检脚本（可选执行）：[scripts/validate-workspace-skills.py](scripts/validate-workspace-skills.py)（Windows 备用：[scripts/validate-workspace-skills.ps1](scripts/validate-workspace-skills.ps1)）
