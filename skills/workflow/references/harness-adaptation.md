# 多智能体与 Harness 动态适配降级指南

`workflow` 启动时按当前环境能力选定最高可用档位，并将档位与核心护栏直接写入本次 `blueprint.md` 供 `task-orchestrator` 自包含执行。

| 档位 | 代表环境 | 架构落法 | 核心防失控护栏 |
| :--- | :--- | :--- | :--- |
| **L4 异步双层多智能体** | **GrokBot、Manus** 等支持异步嵌套调度的多智能体平台 | 主入口只管对齐与汇报；后台异步 orchestrator 独立推进并调度各专家节点，主入口保持空闲 | 各运行独占 `.workflow-runs/<run-id>/`；大产物外置传引用 |
| **L3 单主控 Subagent（本地编码默认）** | Claude Code、Codex、Cursor 等单主控编码 Harness | 主会话暂代 orchestrator，按依赖并发/串行派生独立专家 Subagent，持续落盘 `ledger.md` | **主会话严禁亲自干重型检索或批量读大文件**；单 Subagent 最多挂 1 个主专家 + `task-worker` |
| **L2 平级团队 / Swarm** | 共享任务看板 + 队员直连消息（Agent Teams 等） | 主会话当 Team Lead / orchestrator，看板锁死前后依赖 | 硬约束禁止队员私下越过 orchestrator 交接，须回传验收再解锁下游 |
| **L2b 多 Bot 协作** | 一组常驻外部领域 Bot | 主控/orchestrator Bot 统管调度；专家 Bot 挂载 `expert-*` + `task-worker` | 所有交付回传 orchestrator Bot；黑盒 Bot 不改内部流程，由其做输入输出翻译 |
| **L1 单 Agent 兜底降级** | 纯单窗口无子代理/无外部 Bot | 同会话内按节点分阶段切换角色并落盘产物，每步切回 orchestrator 视角独立核验 | 每节点显式声明当前角色与 Owns/Not Owns，严禁跳过节点揉成一团 |

## 任何档位都不降级的三条底线

1. **无空头节点**：每个节点都必须落位明确专家或补齐临时负责人提示词并注入 `task-worker`。
2. **每步过清单与三态证据**：严禁混淆「产出已改」「验证通过」「原始问题已解决」。
3. **高风险红线必确认**：范围扩大、不可逆变更、合并受保护分支、生产发布、高成本外部操作及对外发送，一律先等用户确认。
