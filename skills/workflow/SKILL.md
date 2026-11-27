---
name: workflow
description: 多专家工作流总入口路由器（/workflow）。当用户显式调用 /workflow 推进复杂任务时启用，负责探测协作档位、初始化运行目录、判定需求是否适合多节点编排，并串联下游编排、预审查、执行与维护技能。
disable-model-invocation: true
---

# 多专家工作流总入口（/workflow）

本技能是 CueFlow 通用协作协议的总入口，只做**环境探测、需求把关与阶段路由**，不限制具体工具、宿主或交付方式。

## 核心原则

1. **单一入口，按环境异步**：对外只与主入口沟通；在支持异步嵌套调度的多智能体平台（如 GrokBot、Manus 等）运行 **L4 异步双层**，在主流单主控编码 Harness 默认落为 **L3**（主会话轻量化调度 + 并发 Subagent）。
2. **单一职责，中心验收**：每个节点明写 `Owns` 与 `Not Owns`；禁止专家私下直传，所有交付经 orchestrator 审清单后再转下游。
3. **串并行按依赖，按资源防冲突**：有前置依赖的串行，互不争抢同一可变资源的并行。
4. **按需直出，项目本地演进**：新建、转正、沉淀与维护的 `expert-*` 与 `workflow-*` 均落盘在当前工作区本地技能目录。

## 执行流程

1. **探测环境档位**：按 [references/harness-adaptation.md](references/harness-adaptation.md) 选定档位（L4 / L3 / L2 / L2b / L1），用 1 句话告知用户，并在后续写入 `blueprint.md`。
2. **判定需求与路由**：
   - 未给出目标时，简短询问目标、验收标准与不做范围；纯咨询用法建议改用 `/workflow-help`。
   - 优先扫描当前工作区本地技能目录的 `workflow-*`：命中则加载该稳定流（支持口头换人/微调）并按其确认门启动。
   - 单步小任务建议「轻量直通」；复杂多阶段需求进入编排。
3. **编排落稿与双选项分流**：
   - 分配独立运行目录 `<workspace>/.workflow-runs/<YYYYMMDD-HHMM>-<slug>/`（存放 `blueprint.md`、`ledger.md` 与 `artifacts/`，首次创建提醒加入 `.gitignore`）。
   - 调用 `workflow-builder` 先行落稿 `blueprint.md`，给出两个选项：
     - **选项 1：`workflow-review` 两阶段预审查**（查专家缺口并给临时提示词草稿 + 揭开可达性迷雾扫阻力 -> 修订蓝图后启动）。
     - **选项 2：直接启动**（提醒用户可顺手补充本次执行前补充项 -> 合入蓝图，由 `task-orchestrator` 自动补齐缺失临时专家提示词并注入 `task-worker` 后直接启动）。
   - 若用户最初已明说「直接开始」，落稿蓝图后按选项 2 直接推进。
4. **执行与收尾**：由 `task-orchestrator`（+ `task-worker`）推进并维护 `ledger.md`；终态交付后输出复盘摘要，提示可按需手动调用 `maintain-workflow-skill` 维护提示词/升级临时负责人，或调用 `workflow-crystallizer` 固化全新流程。

## 参考资料

- 多智能体与 Harness 动态适配降级指南：见 [references/harness-adaptation.md](references/harness-adaptation.md)
