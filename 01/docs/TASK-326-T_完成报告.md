# TASK-326-T 完成报告（326 轮收口总览卡）

> 任务 326-T（01 线）：326 轮收口总览卡（20 份产出总登记）。状态：完成。本报告即总览卡交付物。

## ① 本轮 20 份产出总登记表

| # | 主题 | 交付物路径（01/scripts、01/gw、01/godot 或 01/docs） | 状态 |
|---|---|---|---|
| 326-A | 门禁 R6 槽位健康汇总断言 | scripts/release_check.py（check_r6 + R6_THIRD_BATCH） | 完成 |
| 326-B | 网关 slots_summary 消息 + PROTOCOL 增量 | gw/gateway.py（cmd_slots_summary）+ gw/PROTOCOL.md 两条目 | 完成（往返自证） |
| 326-C | 消息类型清单核对工具 | scripts/msg_inventory_check.py | 完成（发 16/收 15/未登记 0） |
| 326-D | 槽位一致性第三批四台探测 | scripts/slot_consistency_check.py（THIRD_BATCH_SLOTS） | 完成（四台 [INFO] 不判 FAIL） |
| 326-E | 启动决策链直起拒绝前置 | scripts/launch_lib.py（RUN_CANDIDATE_SLOTS） | 完成（apple-ii dry-run 回归 rc=0） |
| 326-F | 网关 healthcheck 挂载门禁 | gw/gateway.py（--healthcheck）+ scripts/verify_all.py（gw_health 步） | 完成（步集 +1，84/84） |
| 326-G | B-05 顶点/材质预算口径常量化 | scripts/device_budget_check.py（B05_* 常量表） | 完成（仍 SKIP，数值照 §2） |
| 326-H | 运行锁 status device_id 过滤 | godot/scripts/gateway_client.gd（_handle_status） | 完成（MISS 0/FAIL 0） |
| 326-I | 全馆功能排期台账 v11 | docs/全馆功能排期台账_v11.md | 完成 |
| 326-J | F 系列待实机清单汇总 v7 | docs/F系列待实机清单汇总_v7.md | 完成（69 项/格不变） |
| 326-K | 回归测试矩阵 v7 | docs/回归测试矩阵扩展_v7.md | 完成（P16~P20 十用例） |
| 326-L | release_check R6 收口卡 | docs/release_check_R6收口卡_v1.md | 完成 |
| 326-M | 第三批四台落地前自检卡 | docs/第三批四台落地前自检卡_v1.md | 完成（三口径一致维持暂停） |
| 326-N | F-16 封版预检总卡 v5 | docs/F16封版预检总卡_v5.md | 完成 |
| 326-O | B-4 实测回填跟进卡 | docs/B4实测回填跟进卡_v1.md | 完成（三条件未齐不催测） |
| 326-P | F-13/F-14 阻塞跟踪滚动卡 | docs/F13F14阻塞跟踪滚动卡_v1.md | 完成（阻塞点不变） |
| 326-Q | 门禁基线复核卡 v2 | docs/门禁基线复核卡_v2.md | 完成（84/84 新基线） |
| 326-R | F-16 封版文档完整性核对 v3 | docs/F16封版文档完整性核对_v3.md | 完成（齐备 + R5-d 9/9） |
| 326-S | 深度模型 gap 收口核对卡 v2 | docs/深度模型gap收口核对卡_v2.md | 完成（八项静态面仍全落地） |
| 326-T | 326 收口总览卡 | docs/TASK-326-T_完成报告.md（本报告） | 完成 |

## ② 台账 v11 ↔ 待实机 v7 一致性核对

- **条数一致**：v7 合计 69 项/格不变，R5-c 机器断言「合计 69 == 母本 9 行加和 69」复跑一致；台账 v11 F-16 阻塞点「69 项清零或降级」口径与 v7 一致。
- **前置一致**：F-13（326-D/E/M 探测/拒绝/自检）、F-8（326-E 直起拒绝前置）、F-6 深化（326-H device_id 过滤）、B-4（326-G/O 口径固化/跟进）四处两卡同步成文。
- **阻塞点一致**：阻塞方均为用户（二进制编译/实机执行/点头产包）+ 03 线（产包定案）+ 04 线（开盖轴/高亮材质规格）+ 46 线（真跑联调）；01 线侧无阻塞——两卡口径无冲突。

## ③ 本轮遗留交接清单

1. **B-4 待实测**：326-G B-05 口径表已固化（仍 SKIP）+ 326-O 三条件未齐不催测；
2. **F-13 待二进制 + 第三批待点头**：第二批三槽 dry-run、第三批四台未建（326-D/E/M 三口径一致维持暂停）；R6 每轮自动探测；
3. **F-14/69 项待用户实机**：回填表/进度跟踪已出（不代填）；合计仍 69 未降级；
4. **R5 转硬仍待四前提齐备**：R5_HARD=False 维持；置 True 按 311-B/321-E 口径；
5. **引擎续 gap 待实机/待他线**：#3 相机插值观感、#4 真跑联调（含 326-H 过滤实机面）、#5 L1-ENC 精确轴、#6 L3 高亮材质（326-S v2 指引）；
6. **门禁基线更新**：verify_all 本轮 **84/84**（9 步含新 gw_health + 75 包，较 321 轮 77/77 +7）；release_check R1 84/84、R2 五槽位全绿、R3 75≥30、R4 1 处、R5-a/b 读 v11、R5-c 读 v7、R5-f PASS、**R6 恒信息**、硬断言 FAIL 0 处 rc=0——下一轮以此为新基线（326-Q v2）。

## 与任务书的漂移

1. 任务书 §3 要求正文 ≥1200 字而红线写 500–600 字：总览卡含 20 份总登记表，按 §3 交付物口径执行（正文区 ≥1200 字），与前六轮总览卡同口径。
2. R6 的 dry-run 计数为 5（含 fake-slot/fake 两个 native 样例槽位）：run_status_of 对有 module 无 binary 的槽位一律判 dry-run，fake 系无二进制要求属既有统称口径——R6 恒信息级如实计数，不修正判定。
3. 交付落点统计：326 轮次共改 7 个源文件（release_check.py、gateway.py、PROTOCOL.md、msg_inventory_check.py〔新〕、slot_consistency_check.py、launch_lib.py、verify_all.py、device_budget_check.py、gateway_client.gd 共 9 处）+ 新增 11 份文档卡 + 20 份完成报告，全部在 01 线目录内。
4. 执行备注：验收命令按仓库实际用 `python`；两条门禁在无他线 python 进程窗口串行干净复跑（verify 84/84、release_check 硬断言 FAIL 0 处 rc=0），日志见下。

## 验收日志

```
== verify_all --daily --cache（尾部）==
结果：84/84 通过
验收缓存已写 D:\work\01\repo\01\docs\verify_last.json
VERIFY_RC=0

== release_check.py（R5 全行 + R6 三行 + 汇总）==
[INFO] R5-a 台账 全馆功能排期台账_v11.md §① F-1~F-6 销账登记 6/6 行状态+产物成文（信息级，R5_HARD=False 不计 rc）
[INFO] R5-b 台账 全馆功能排期台账_v11.md §② F-7~F-16 排期登记 10/10 行成文（信息级，R5_HARD=False 不计 rc）
[INFO] R5-c 汇总卡 F系列待实机清单汇总_v7.md 合计 69 vs 母本 9 行加和 69 一致（信息级，R5_HARD=False 不计 rc）
[INFO] R5-d 封版文档齐备性 9/9 文件在案（信息级，R5_HARD=False 不计 rc）
[INFO] R5-e 残留扫描 8 文件：命中 0 处（无臆造残留）（恒不计 rc）
[PASS] R5-f 扩展自守：R1~R5 全硬断言 FAIL 0 处
[INFO] R6 槽位健康汇总：live 3（mame-apple2,simh-pdp8,stella）/ dry-run 5（fake-slot,simh-altair-8800,simh-hp2100,simh-nova,fake）/ missing 0（无）
[INFO] R6 第三批四台未建槽位：hercules-s370,openmsx-msx2,mini-vmac-macplus,86box-pcxt（预留方案态，321-A 维持暂停）
[INFO] R6 完工包 ready 75 / wip 0（恒信息级，不计 rc）
汇总：硬断言 FAIL 0 处 → rc=0
RC=0
```
