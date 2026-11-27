---
name: workflow-crystallizer
description: 当前工作区稳定工作流编译器技能。当一套动态跑通的工作流值得长期复用时由用户显式调用，从运行目录去噪编译为内置默认专家、口头替换与启动确认门的稳定工作流，落盘至当前工作区本地技能目录（workflow-<slug>/SKILL.md）。
disable-model-invocation: true
---

# 稳定工作流编译器（Workflow Crystallizer）

本技能将跑顺的动态协作去噪编译为**当前项目工作区**的可复用稳定工作流，不重复发明调度协议，直接复用 `workflow`、`task-orchestrator` 与 `task-worker`。

## 落盘约定

- 严格落盘到当前工作区本地技能目录（优先复用 `.cursor/skills/` -> `.claude/skills/` -> `.agents/skills/` -> `.pi/skills/`，兼容显式 `skills/`；无则按当前 Harness 默认创建）。
- 平铺路径固定为 `<workspace-skills-dir>/workflow-<slug>/SKILL.md`，目录名与 `name` 严格一致，默认设 `disable-model-invocation: true`。

## 编译流程

1. **盘点实战素材**：读取最近 `<workspace>/.workflow-runs/<run-id>/` 的 `blueprint.md`、`ledger.md` 与复盘摘要，提炼工作流 slug、适用场景、串并行依赖拓扑、默认专家（优先绑定当前工作区 `expert-*`）、必交证据与实战避坑护栏（缺项最多追问 1 轮）。
2. **生成草稿**：按 [references/stable-workflow-template.md](references/stable-workflow-template.md) 生成草稿，必须内置三项机制：① 默认专家与依赖表；② 口头动态替换负责人/调范围；③ 未明说「直接开始」时的启动前全员清单确认门。
3. **顺带提示**：若本次有表现顺利的临时负责人，询问是否联动 `create-expert` 一并转正到当前工作区。
4. **确认后落盘**：展示完整草稿与目标路径，获用户确认后写入并按需跑工作区技能校验脚本。

## 参考资料

- 稳定工作流 `SKILL.md` 标准模板：见 [references/stable-workflow-template.md](references/stable-workflow-template.md)
