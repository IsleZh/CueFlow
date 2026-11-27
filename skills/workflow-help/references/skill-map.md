# CueFlow 技能地图、情境决策树与排障速查

## 一、全套技能速查（均平铺为一级目录；入口/写资产锁手动，阶段与专家/外壳按窄条件自动触发）

| 技能名称 | 触发方式 | 定位 | 关键检查点 |
| :--- | :--- | :--- | :--- |
| `workflow-help` | 手动 `/workflow-help` | 只读向导：答疑、路由建议、给现成指令与排障 | 只推荐不执行，说完即停 |
| `workflow` | 手动 `/workflow` | 总入口：探测档位（L4->L1）、建运行目录、判需求并路由 | 蓝图落稿后二选一 |
| `workflow-builder` | `/workflow` 串联或显式调用 | 拆解串并行依赖与边界，先落稿 `blueprint.md` 并给双选项 | 落稿后选审查或直启 |
| `workflow-review` | 选选项 1 或显式调用 | 两阶段预审查：查专家缺口给临时提示词 + 四问揭迷雾扫阻力 | 仅对硬卡点做轻量拍板 |
| `task-orchestrator` | 启动后自动串联 | 调度中枢（orchestrator）：补齐临时专家、管账本、按依赖/资源隔离调度与审清单 | 红线、人机接力或打回达 2 次时请示 |
| `task-worker` | 收到派工单自动启用 | 薄交接外壳：入口核对、守边界、产物外置引用与极简回执 | 越界或红线动作必停 |
| `maintain-workflow-skill` | 手动调用 | 复盘运行目录，维护当前工作区 `workflow-*`/`expert-*` 并确认临时负责人升级 | 展示四维提案，确认后才改 |
| `create-expert` | 手动或维护联动 | 先调研当前工作区，创建或转正 `expert-<slug>` 到当前工作区 | 审草稿与目标路径后落盘 |
| `workflow-crystallizer` | 手动调用 | 去噪编译全新跑通的流程为当前工作区 `workflow-<slug>` | 确认草稿后落盘 |

## 二、情境决策树

- **模糊想法不确定要不要拆流程** -> `/workflow`（Step 1 判定直通或编排）。
- **担心缺专家或工具/交接跑不通** -> `/workflow` -> 蓝图落稿后选 **选项 1（`workflow-review`）**。
- **赶时间想直接开跑** -> `/workflow` -> 选 **选项 2（直接启动）** 并顺手附带执行前补充项，系统自动补齐临时专家并注入 `task-worker`。
- **复用本项目已有稳定流** -> `/workflow` 点名对应 `workflow-*`（可口头换人，加「直接开始」跳过清单确认）。
- **给当前项目新建专家** -> `/create-expert`（自动调研当前工作区后落盘项目本地）。
- **跑完想优化提示词或让临时负责人转正** -> 手动 `/maintain-workflow-skill`。
- **新流程跑顺想长期复用** -> `/workflow-crystallizer`。

## 三、目录约定

- **项目技能目录**（新建、转正、沉淀与维护均限定当前工作区）：优先复用 `.cursor/skills/` -> `.claude/skills/` -> `.agents/skills/` -> `.pi/skills/`（兼容 `skills/`），平铺命名 `expert-<slug>/SKILL.md` 与 `workflow-<slug>/SKILL.md`。
- **运行态目录**：每次运行独占 `<workspace>/.workflow-runs/<YYYYMMDD-HHMM>-<slug>/{blueprint.md, ledger.md, artifacts/}`（建议加入 `.gitignore`）。

## 四、常见排障

| 现象 | 原因 | 修复动作 |
| :--- | :--- | :--- |
| 主会话不能边聊边跑长任务 | L4 异步双层主要服务 GrokBot/Manus 等多智能体平台；本地编码 Harness 默认 L3 | 属正常降级；L3 下主会话不干重活、靠子代理并发，进度落盘 `ledger.md` |
| 专家越界改别人东西 | `Not Owns` 或可变资源隔离不够明确 | 让 orchestrator 退回（最多 2 次）；事后用 `/maintain-workflow-skill` 收紧边界 |
| 中途因缺工具/通道卡住 | 跳过了可达性预审查 | 让 orchestrator 原地做轻量探测并给热降级选项；后续复杂活选选项 1 预审查 |
| 遇登录/授权/交互需人工 | 自动化无法越过人机界面或红线 | 保持现场转 `待人工接力`，人工完成后原地恢复 |
| 新建专家/工作流找不到 | 未落在当前 Harness 扫描的工作区技能目录或命名不一致 | 运行 `validate-workspace-skills.py`（或 `.ps1`）核查位置与命名 |
