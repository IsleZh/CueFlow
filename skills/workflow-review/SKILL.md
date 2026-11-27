---
name: workflow-review
description: 两阶段工作流预审查技能（专家就位 + 可达性揭迷雾）。仅在已进入 /workflow 流程选择「选项 1：workflow-review」或用户明确要求审查已有工作流蓝图时启用。阶段一查专家缺口与边界依赖并主动起草临时负责人提示词；阶段二先自查工具、输入、权限与交接通道可达性，以低心智负担选项清扫阻力后修订蓝图。
---

# 两阶段工作流预审查（Workflow Review）

本技能遵循「**只探路清障碍，不下场干业务**」原则：阶段一确保「有人接得住」，阶段二揭开地图迷雾，提前清扫会导致低效或跑不通的隐形阻力。

> **诚实预期**：本步骤仅为开工前预审查；运行期间暴露的真实问题仍由 orchestrator 按实测证据动态处理。

## 阶段一：专家就位与结构审查

读取 `<run-dir>/blueprint.md`，逐节点核查：
1. **专家就位度**：对应 `expert-*`（当前工作区优先，其次基线）或常驻 Bot 是否真实存在且专业对口；缺失或不对口判定为「专家缺口」。
2. **边界与依赖**：每个节点是否写清 `Owns` 与 `Not Owns`；前后依赖是否串行且经 orchestrator 审清单；并行节点是否互不争抢同一可变资源。
3. **缺口处理**：存在缺口时给出两个选择（用户安排临时负责人 / 启用临时专家提示词），并**不等用户催**，立刻按 [references/temp-owner-template.md](references/temp-owner-template.md) 写好可直接使用的临时负责人提示词草稿。

## 阶段二：可达性深度预审查（揭开地图迷雾）

沿着蓝图逐节点核查四问（详见 [references/reachability-fog-checklist.md](references/reachability-fog-checklist.md)）：**工具与调用方式可达吗？前置输入与权限就绪吗？交付产物下游拿得到吗？验收证据跑得出来吗？**

遵守三条低心智负担铁律：
1. **能自己查清的绝不问用户**：按当前平台原生只读能力主动探测配置、环境、路径或向远端节点做轻量自检；查清的事实直接补进蓝图，不丢给用户填表。
2. **三级分级**：🔴 **不可达硬卡点**（不解决必失败）、🟡 **高阻力摩擦点**（可跑但极低效）、🌫️ **下游动态迷雾**（依赖上游产出，交由运行期 orchestrator 动态处理）。
3. **带着方案来问**：每个 🔴/🟡 项给出 2～3 个低门槛化解选项并标出推荐项（补齐配置 / 换现有替代能力 / 降级占位或人工兜底），让用户一句话拍板。

## 审查收尾

一次性合并呈现阶段一与阶段二结论（不碎片化追问）；获用户拍板后将所有结论修订写入 `<run-dir>/blueprint.md`，提醒可附加执行前补充项，随即移交 `task-orchestrator` 启动。

## 参考资料

- 临时负责人完整提示词模板：见 [references/temp-owner-template.md](references/temp-owner-template.md)
- 可达性四问清单与低负担汇报模板：见 [references/reachability-fog-checklist.md](references/reachability-fog-checklist.md)
