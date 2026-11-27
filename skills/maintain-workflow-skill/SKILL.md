---
name: maintain-workflow-skill
description: 当前工作区的工作流与专家提示词维护技能（手动触发）。任务完成后由用户手动调用，基于本次运行目录复盘并提出当前工作区 workflow-* 与 expert-* 的增量维护建议，并确认表现顺利的临时负责人是否升级为正式专家。
disable-model-invocation: true
---

# 工作流与专家提示词维护（Maintain Workflow Skill）

本技能仅在用户**手动调用**时运行，专门在**当前项目工作区下**基于实战证据增量优化提示词资产，不改动全局共享内核。

## 维护流程

1. **盘点素材**：读取本次 `<workspace>/.workflow-runs/<run-id>/`（默认最近一次）的 `blueprint.md`、`ledger.md`、复盘摘要与临时负责人提示词，并扫描当前工作区本地技能目录的 `workflow-*` 与 `expert-*`。
2. **输出四维维护提案（先确认再落盘）**：按 [references/maintenance-checklist.md](references/maintenance-checklist.md) 一次性列出建议：
   - **已有工作流提示词**：仅基于真实返工、漏验项或边界偏差提增量精修（若为全新跑通且可复用流程，提示可衔接 `workflow-crystallizer`）。
   - **已有专家提示词**：补齐暴露的必备前提、边界或验证标准，清理误混入的通用交接冗余条款。
   - **临时负责人升级确认**：对本次工作顺利且可复用的临时负责人，逐一询问是否联动 `create-expert` 升级落盘为当前工作区的 `expert-<slug>`。
   - **项目级接入补充**：如有经验证的项目工具/环境约定，提议同步到对应工作区专家或项目文档。
3. **确认后落盘与校验**：仅执行用户同意的修改（保持精炼防膨胀）；同意升级的临时负责人直接调用 `create-expert` 落盘；完成后按需运行工作区技能校验脚本并汇报改动摘要。

## 参考资料

- 四维度维护检查表与提案模板：见 [references/maintenance-checklist.md](references/maintenance-checklist.md)
