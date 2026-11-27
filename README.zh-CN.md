# CueFlow

[![Validate Skills](https://github.com/IsleZh/CueFlow/actions/workflows/validate.yml/badge.svg)](https://github.com/IsleZh/CueFlow/actions/workflows/validate.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

[English](README.md) | **简体中文**

**CueFlow** 是一套轻量、领域无关的多专家 Skill 协作协议（`v0.1`），让 AI 像真实研发团队一样**分工明确、按交付依赖推进、逐关审清单**，且不绑定具体工具链、运行宿主或交付载体。

> **双分支说明**：`main` 分支发布纯英文版 Skill；`chinese` 分支为主开发分支，提供中文版 Skill。

---

## 核心设计哲学

1. **单一入口，按环境实现异步**：对外只与一个主入口对话；在支持异步嵌套调度的多智能体环境下由后台 `orchestrator` 带队推进、主入口保持空闲；在单主控编码 Harness 下自动降级为主会话轻量化调度 + 并发子代理。
2. **单一职责，杜绝越界与乱飞**：每个节点同时写清「负责什么（Owns）」与「明确不负责什么（Not Owns）」；禁止专家私下直传，所有交付统一回传 `orchestrator` 审清单后再转交下游。
3. **Flow 清晰、串并行结合，按交付依赖推进**：有前后交付依赖的环节严格串行（如美术生产 -> `orchestrator` 验收 -> 资源管线入库 -> `orchestrator` 验收），互不阻塞的支线并行提速（如同步灰盒开发），全部过关后再合流实装验证。
4. **按需直出，项目本地演进**：不为一次性需求提前手写维护固定流程；新建、转正、沉淀与维护的专家（`expert-*`）与稳定工作流（`workflow-*`）均落盘在当前项目工作区。

---

## 快速上手与 15 秒体验

### 15 秒真实交互

```text
你：   /workflow 做一个新战斗技能，包含美术资产生产和引擎内实装验证。

Agent：[蓝图已落稿] -> .workflow-runs/20261127-combat-skill/blueprint.md
       - 支线 A（串行）：N1 美术生产 -> orchestrator 验收 -> N2 资源管线入库 -> 验收
       - 支线 B（并行）：N3 开发灰盒逻辑 -> orchestrator 验收
       - 合流（N2 + N3）：N4 开发正式实装 + 引擎内联合验证
       - 发现缺口：当前工作区尚无 N1 对应专家（已标为待补齐）

       请选择下一步：
       1. 进入 workflow-review 预审查（先出临时专家提示词 + 可达性预查清阻力）
       2. 直接启动（可顺手补充执行前要求；缺口节点自动补齐临时专家并注入 task-worker）

你：   2，用 feat/fireball 分支，这轮先跳过正式美术直接用灰盒占位。

Agent：已合入补充项 -> 初始化 ledger.md -> 开始调度 N3、N4...
       （交付完成后）已提交验证证据与运行复盘摘要。
       提示：如需优化工作区提示词或把顺利的临时负责人转正，可手动发 /maintain-workflow-skill。
```

### 日常 4 条高频命令

- **推进新需求 / 复用已有流程**：发 `/workflow <需求描述或文档路径>`；蓝图落稿后可二选一（选项 1 预审查 / 选项 2 直接启动并附补充项）。复用已沉淀工作流时可口头换人，加「直接开始」跳过启动确认。
- **给当前项目新建专家**：发 `/create-expert`，自动先调研当前工作区再生成 `expert-<slug>`。
- **跑完一轮迭代维护与沉淀**：手动发 `/maintain-workflow-skill` 优化当前工作区提示词并确认是否把顺利的临时负责人转正；全新跑顺的流程想长期复用则发 `/workflow-crystallizer` 固化为 `workflow-<slug>`。
- **拿不准用哪个技能 / 排障**：发 `/workflow-help` 或 `/workflow-help <你的处境>`（只读向导，给出建议与现成指令即停，绝不擅自开工）。

---

## 安装说明

### 推荐：直接发给你的 AI Agent 自动安装

复制对应一句话发给你的 AI Agent（Cursor、Claude Code、Codex、Antigravity 等），Agent 会自动阅读 `INSTALL.md` 完成探测、安装与校验：

```text
# 安装中文版 Skill（chinese 分支）
帮我安装 CueFlow：https://github.com/IsleZh/CueFlow/blob/chinese/INSTALL.md

# 安装纯英文版 Skill（main 分支）
帮我安装 CueFlow：https://github.com/IsleZh/CueFlow/blob/main/INSTALL.md
```

### 命令行快捷安装（`skills` CLI）

```bash
# 推荐：安装中文版 9 个通用核心协议技能（全局加 -g，仅装当前项目去掉 -g）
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

# 或全量安装中文版 12 个技能（含 3 个游戏研发专家样例）
npx -y skills add https://github.com/IsleZh/CueFlow/tree/chinese -g --all -y
```

> 安装纯英文版（`main` 分支）可将上方地址替换为 `IsleZh/CueFlow`。离线复制与多 Bot 挂载方式见 [INSTALL.md](INSTALL.md)。

---

## 核心功能与运转方式

### 1. 三层逻辑与内置技能一览

```mermaid
flowchart TD
    subgraph L1["L1 通用协议内核 · 9 个核心技能"]
        WH["workflow-help · 只读向导与排障"]
        WF["workflow · 总入口 /workflow"]
        WB["workflow-builder · 需求拆解与蓝图落稿"]
        WR["workflow-review · 专家缺口审查与可达性预查"]
        TO["task-orchestrator · 调度中枢与交付验收"]
        TW["task-worker · 专家节点薄交接外壳"]
        MW["maintain-workflow-skill · 跑后维护与转正确认"]
        CE["create-expert · 工作区新建或转正专家"]
        WC["workflow-crystallizer · 沉淀稳定工作流"]
    end

    subgraph L2["L2 领域专家池 · expert-* (随项目生长 + 3 个样例)"]
        E1["expert-art-production-lead"]
        E2["expert-asset-pipeline-lead"]
        E3["expert-dev-lead"]
        E4["更多项目专属专家..."]
    end

    subgraph L3["L3 稳定工作流 · workflow-* (实战沉淀到项目工作区)"]
        W1["workflow-meta-dev (示例)"]
        W2["workflow-combat-dev (示例)"]
    end

    WF --> WB
    WF -.->|"命中已有流程"| L3
    WB -.->|"匹配专家"| L2
    WB --> WR
    TO -->|"套 task-worker 派活"| L2
    TO -.-> WC
    WC --> L3
    MW -.-> CE
    CE --> L2
```

| 技能 | 做什么用 |
| :--- | :--- |
| `workflow` | `/workflow` 总入口：按环境能力自动适配协作方式、判定需求并串联全流程 |
| `workflow-help` | `/workflow-help` 只读向导：答疑、路由建议、给现成指令与排障 |
| `workflow-builder` | 分析需求案、扫描可用专家、生成串并行依赖蓝图并给出审查/直启双选项 |
| `workflow-review` | 可选两阶段预审查：补齐缺失专家的临时提示词 + 预先清扫工具/权限/交接阻力 |
| `task-orchestrator` | 唯一调度中枢：维护进度账本、按依赖串并行派工、审查交付清单与三态证据 |
| `task-worker` | 注入给执行节点的薄外壳：入口核对、严守边界、产物外置引用与极简回执 |
| `maintain-workflow-skill` | 任务完成后手动复盘，维护当前工作区工作流/专家提示词并确认临时负责人转正 |
| `create-expert` | 先调研当前工作区，再创建或转正 `expert-<slug>` 到项目本地 |
| `workflow-crystallizer` | 把跑顺的动态流程编译沉淀为项目本地可复用的 `workflow-<slug>` |
| 3 个 `expert-*` 样例 | 内置的美术生产、资源管线、开发负责 3 个游戏研发专家样例（可选安装） |

### 2. 真实协作流转（串并行结合 + 逐关验收）

以游戏功能开发为例，展示需求如何按交付依赖在串行与并行支线间流转并合流验收：

```mermaid
flowchart LR
    Me["你 (提需求 / 拍板)"] <-->|"单一入口"| Main["主入口 Agent"]
    Main -->|"确认或直启"| OR["orchestrator (按依赖调度与验收)"]
    OR -.->|"里程碑 / 红线 / 人工接力"| Main

    subgraph TrackA["支线 A：资产线 (有前后依赖, 串行)"]
        Art["美术生产负责人"] --> G1["orchestrator 审清单"]
        G1 --> Pipe["资源管线负责人 (规范与入库)"]
        Pipe --> G2["orchestrator 审清单"]
    end

    subgraph TrackB["支线 B：逻辑线 (互不阻塞, 并行)"]
        DevGray["开发负责人 (灰盒逻辑)"] --> G3["orchestrator 审清单"]
    end

    subgraph Merge["合流阶段 (A 与 B 均通过后启动)"]
        Realize["开发负责人 (正式实装 + 引擎验证)"] --> G4["orchestrator 终态验收"]
        G4 --> Done["交付结果 (按需维护或沉淀)"]
    end

    OR --> Art
    OR --> DevGray
    G2 --> Realize
    G3 --> Realize
```

---

## 贡献与开源协议

欢迎提交 Issue 与 PR，详见 [CONTRIBUTING.md](CONTRIBUTING.md) 与 [CHANGELOG.md](CHANGELOG.md)。

本项目基于 [MIT License](LICENSE) 开源。
