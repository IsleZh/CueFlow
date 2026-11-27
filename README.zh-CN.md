# CueFlow

[![Validate Skills](https://github.com/IsleZh/CueFlow/actions/workflows/validate.yml/badge.svg)](https://github.com/IsleZh/CueFlow/actions/workflows/validate.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

[English](README.md) | **简体中文**

一套**轻量、领域无关的通用多专家协作 Skill 协议仓库**（`v0.1`）。

它只负责「需求拆解、职责边界、依赖调度、交付验收与项目本地演进」，**不绑定具体工具链、运行宿主或交付载体**——无论你的工作流使用 CLI、API、浏览器、桌面 GUI，还是跨云电脑/虚拟机通过 Git 或云盘交付，协议都天然兼容且不成为阻力。

---

## 快速安装（推荐：直接发给你的 AI Agent）

本仓库采用双分支维护：**`main` 分支提供纯英文版 Skill**，**`chinese` 分支提供中文版 Skill（主开发分支）**。按你偏好的提示词语言，复制对应一句话发给你的 AI Agent（Cursor、Claude Code、Codex、Antigravity、GrokBot、Manus 等）即可自动安装与校验：

```text
# 安装中文版 Skill（chinese 分支）
帮我安装 CueFlow：https://github.com/IsleZh/CueFlow/blob/chinese/INSTALL.md

# 安装纯英文版 Skill（main 分支）
帮我安装 CueFlow：https://github.com/IsleZh/CueFlow/blob/main/INSTALL.md
```

### 命令行快捷安装（支持 `skills` CLI）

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

> 如需通过 CLI 安装**纯英文版**（`main` 分支），将上方地址替换为 `IsleZh/CueFlow` 即可。离线手动安装、多 Bot 平台挂载与校验步骤见 [INSTALL.md](INSTALL.md)。

---

## 15 秒看懂真实使用体验

```text
你：   /workflow 做一个新战斗技能，包含美术资产生产和引擎内实装验证。

Agent：[已匹配 L3 档位] 蓝图已落稿 -> .workflow-runs/20261127-combat-skill/blueprint.md
       - 支线 A（串行）：N1 美术生产 -> orchestrator 验收 -> N2 资源管线入库 -> 验收
       - 支线 B（并行）：N3 开发灰盒逻辑 -> orchestrator 验收
       - 合流（N2 + N3）：N4 开发正式实装 + 引擎内联合验证
       - 发现缺口：当前工作区尚无 N1 对应专家（已标为待补齐）

       请选择下一步：
       1. 进入 workflow-review 两阶段预审查（先出临时专家提示词 + 四问揭迷雾扫工具链阻力）
       2. 直接启动（可顺手补充本次执行前要求；缺口节点自动补齐临时专家提示词并注入 task-worker）

你：   2，用 feat/fireball 分支，这轮先跳过正式美术直接用灰盒占位。

Agent：已合入补充项 -> 初始化 ledger.md -> 开始调度 N3、N4...
       （交付完成后）已提交三态验证证据与运行复盘摘要。
       提示：如需迭代工作区提示词或把顺利的临时负责人转正，可手动发 /maintain-workflow-skill。
```

---

## 核心设计哲学

1. **单一入口，按环境实现异步**：对外只与主入口对话；在 **GrokBot、Manus** 等多智能体环境下原生运行 **L4 异步双层**（后台 orchestrator 带队，主入口始终空闲）；在主流单主控编码 Harness 下自动落为 **L3**（主会话轻量化调度 + 并发 Subagent，严禁主会话亲自干重活）。
2. **单一职责，杜绝越界与乱飞**：每节点明写 `Owns` 与 `Not Owns`；严禁专家私下直传，全部交付回传 orchestrator 审清单后再转交下游。
3. **串并行按依赖、按资源防冲突**：有前后交付依赖的串行，互不争抢同一可变资源的并行；产物以「下游可访问引用」交接（同机本地路径、Git 提交或云盘链接均可），不绑死载体。
4. **按需直出，项目本地演进**：不为一次性需求手写维护固定流程；所有新建、转正、沉淀与维护的 `expert-*` 与 `workflow-*` 均落盘在**当前项目工作区**，运行台账隔离在 `.workflow-runs/<run-id>/`。

---

## 仓库结构（标准多 Skill 布局）

全部 12 个 Skill 位于 `skills/` 一级子目录下，目录名与 frontmatter `name` 严格 1:1 一致：
- **5 个显式入口与写资产技能**设 `disable-model-invocation: true`，彻底避免日常闲聊误触发；
- **7 个串联阶段与专家/外壳技能**开放自动触发并用窄描述控范围，同时兼容多 Bot 自动启用与 Harness 串联。

```text
CueFlow/
├── README.md                                       # 英文总览
├── README.zh-CN.md                                 # 简体中文总览（本文）
├── INSTALL.md                                      # 给 AI Agent 看的自动安装文档
├── CONTRIBUTING.md
├── CHANGELOG.md
├── LICENSE                                         # MIT
├── .gitattributes
├── .gitignore
├── .github/workflows/validate.yml                  # CI 技能合规自动校验
└── skills/
    ├── workflow-help/                              # [只读向导] /workflow-help（答疑、路由建议与排障，绝不开工）
    ├── workflow/                                   # [总入口] /workflow（环境档位探测、建运行目录、需求路由）
    ├── workflow-builder/                           # [设计态] 需求拆解、先落稿 blueprint.md 并给双选项
    ├── workflow-review/                            # [审查态·可选] 两阶段预审查（专家缺口 + 四问揭迷雾）
    ├── task-orchestrator/                          # [运行态 Hub] 调度中枢（补齐临时专家、账本、验收、打回上限、人机接力）
    ├── task-worker/                                # [运行态 Spoke] 薄交接外壳（收到派工单自动启用）
    ├── maintain-workflow-skill/                    # [维护态·手动] 维护当前工作区提示词并确认临时负责人升级
    ├── create-expert/                              # [资产生产] 调研当前工作区，创建或转正 expert-*（含跨平台校验脚本）
    ├── workflow-crystallizer/                      # [沉淀态] 将跑顺的全新流程编译落盘为当前工作区 workflow-*
    ├── expert-art-production-lead/                 # [可选样例] 美术生产负责人
    ├── expert-asset-pipeline-lead/                 # [可选样例] 资源管线负责人
    └── expert-dev-lead/                            # [可选样例] 开发负责人
```

---

## 端到端协作流转图

```mermaid
flowchart LR
    Help["/workflow-help (只读向导, 推荐即停)"] -.-> Start
    Start["/workflow + 需求"] --> Env["探测档位 (L4 -> L1) + 判定需求"]
    Env -->|"命中工作区 workflow-*"| Stable["加载稳定流"]
    Env -->|"单步小任务"| Light["轻量直通"]
    Env -->|"需多节点编排"| Build["workflow-builder 落稿 blueprint.md"]

    Build --> Choice["向用户给双选项"]
    Choice -->|"选项 1: 预审查"| Review["workflow-review 查缺口 + 四问揭迷雾 -> 修订蓝图"]
    Choice -->|"选项 2: 直接启动 (可附补充项)"| FastStart["合入补充项 + 自动补齐临时专家并注入 task-worker"]

    Stable --> Exec["task-orchestrator 调度执行并维护 ledger.md"]
    Review --> Exec
    FastStart --> Exec

    Exec --> Done["交付结果 + 复盘摘要"]
    Done -.->|"手动维护"| Maintain["maintain-workflow-skill 维护工作区提示词"]
    Maintain -.->|"确认转正"| CreateExp["create-expert 落盘当前工作区 expert-*"]
    Done -.->|"固化新流程"| Cryst["workflow-crystallizer 落盘当前工作区 workflow-*"]
```

---

## 安装后快速上手

- **拿不准怎么用 / 卡住了**：发 `/workflow-help` 或 `/workflow-help <你的处境>`。
- **新复杂需求**：发 `/workflow` + 需求描述/文档 -> 蓝图落稿至 `.workflow-runs/<run-id>/blueprint.md` 后二选一（选项 1 两阶段预审查 / 选项 2 直接启动并附补充项）。
- **给当前项目建专家**：发 `/create-expert`（先自动调研当前工作区，再落盘到项目本地技能目录）。
- **跑完一轮维护沉淀**：手动发 `/maintain-workflow-skill` 维护当前工作区提示词并确认临时负责人转正；全新跑顺的流程想长期复用则发 `/workflow-crystallizer`。

---

## 贡献与开源协议

欢迎提交 Issue 与 PR，详见 [CONTRIBUTING.md](CONTRIBUTING.md) 与 [CHANGELOG.md](CHANGELOG.md)。

本项目基于 [MIT License](LICENSE) 开源。
