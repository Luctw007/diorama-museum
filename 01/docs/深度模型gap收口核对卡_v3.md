# 深度模型 gap 收口核对卡 v3（docs/深度模型gap收口核对卡_v3.md · TASK-336-I）

> TASK-336-I 交付。gap 收口 v1（311-J）、v2（326-S）的滚动版：复核八项差距状态，确认静态面仍全落地、引擎侧零新增改动、待实机项不变。
> 只改 01 目录，纯核对，**不实机、不改 explode_controller.gd/gateway_client.gd**；v2 保留原文。

## ① 八项差距逐条状态表（v3 刷新）

| # | 能力 | 状态 | 符号/任务号 | 说明 |
|---|---|---|---|---|
| 1 | 多级树爆炸 | 已落地（无差距） | _apply_explode + MAX_DEPTH=8 | 无遗留 |
| 2 | 级联/子树爆炸 | 已落地 | explode_subtree（306-G） | 观感待实机 |
| 3 | 相机聚焦运镜 | 已落地 | focus_node + player._on_focus_requested（306-H/316-M） | 观感待实机 |
| 4 | 运行锁 | 已落地（接线 + 326-H device_id 过滤防御） | _handle_status → set_device_running | 多设备 status 广播不串扰；真跑联调待 46 线 launch |
| 5 | 部件类轴预设 | 已落地 | AXIS_PRESET（311-H） | L1-ENC +Y 占位待核实 |
| 6 | L3 代表件高亮层 | 已落地 | _rep_highlight（306-I） | 材质待 04 线规格 |
| 7 | 面包屑导航 | 已落地（数据态） | _breadcrumb（306-J） | UI 归 04 线 |
| 8 | 深层性能回收 | 已落地 | _set_subtree_visibility（306-K） | 实机性能待验 |

- v3 复核：336 轮无引擎源码改动，八项与 v2 一致（gd_symbol_check 复跑 explode_controller/gateway_client 符号入池、MISS 0，见 336-I 报告日志块）。

## ② 结论

- **八项静态面仍全部已落地、326-H 变更零破坏、引擎侧零新增改动**：#4 只增过滤条件（device_id 空或 == DEVICE_ID 才驱动），running→true/其余→false 判定语义不变，节点/方法缺失仍静默。
- **待实机项不变**：#2 观感/#3 观感/#4 真跑联调/#6 材质表现/#8 性能，与 v1/v2 一致。

## ③ 剩余 gap 任务指引（沿用 v1）+ v2→v3 变更说明

- 指引：#3 相机插值本体（316-M 已接线，观感待实机）；#4 真跑联调（46 线 launch 后验，含 device_id 过滤实测）；#5 类码来源（annotations/03 线）；#6 高亮材质（04 线规格，§2 类码色表可参照）。
- v2→v3 变更：1) 八项状态零变化（336 轮无引擎改动），表格与 v2 一致并增 v3 复核注记；2) 结论增「引擎侧零新增改动」判定；3) 命名纪律复跑（gd_naming_check FAIL 0）补充佐证。
