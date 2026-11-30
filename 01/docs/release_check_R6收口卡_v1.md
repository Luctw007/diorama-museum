# release_check R6 收口卡 v1（docs/release_check_R6收口卡_v1.md · TASK-326-L）

> TASK-326-L 交付。326-A 已把 R6 槽位健康汇总落地进 release_check.py（恒信息级），本卡做收口验证。
> 只改 01 目录，纯收口核对，**不改 R1~R5、不置 R5_HARD、不把 R6 升级为硬断言**。

## ① R6 逐项断言核对表

| 项 | 预期口径 | 复跑输出 | 判定 |
|---|---|---|---|
| live 计数 | slots_available 中 binary_path 就位台数 | live 3（mame-apple2,simh-pdp8,stella） | ✓ 与 --list 三台「二进制就位」一致 |
| dry-run 计数 | module 非空 + binary 缺失台数 | dry-run 5（fake-slot,simh-altair-8800,simh-hp2100,simh-nova,fake） | ✓（fake-slot/fake 为 native 无二进制要求样例，计数如实） |
| missing 计数 | module 空（预留未转正）台数 | missing 0（无） | ✓ 第二批三槽均已转正，无 missing |
| 第三批四台未建提示 | R6_THIRD_BATCH 中不在 slots 视图的台 | hercules-s370,openmsx-msx2,mini-vmac-macplus,86box-pcxt（预留方案态） | ✓ 与 321-A 维持暂停一致 |
| 完工包计数 | discover_packages_full 返回值 | ready 75 / wip 0 | ✓ 与 R3 复跑数字一致 |

## ② 结论

- **R6 恒信息级不计 rc**：check_r6 只 print 不调 mark；R1~R5 判定零改动（复跑 R5-a~e [INFO] + R5-f [PASS] + 汇总 FAIL 0 处 rc=0 佐证，见 326-L 报告日志块）。
- R6 位置：main() 中 check_r5f() 之后调用——不影响 R5-f 自守语义（f 判 R1~R5 域，R6 在其后）。

## ③ 与 326-A 任务书漂移核对

- **无漂移**：按任务书实现 check_r6 + R6_THIRD_BATCH 常量 + main 调用点；输出三行 [INFO]（汇总行/第三批提示行/完工包行）与任务书 §3 一致。
