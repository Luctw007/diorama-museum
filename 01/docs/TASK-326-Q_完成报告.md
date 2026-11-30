# TASK-326-Q 完成报告

> 任务 326-Q（01 线）：门禁基线复核卡 v2（承接 321-S + 326-A/F）。状态：完成。

## 交付物清单

- `D:\work\01\repo\01\docs\门禁基线复核卡_v2.md`（新增另存 ≥1200 字节；v1 保留原文）：①两门禁基线复核表（verify 步数/通过数、release R1~R6，各列：门禁/321 基线/326 复跑/是否漂移）；②结论（326 新基线 + R6 恒信息级、gw_health 判硬）；③残留/降级口径登记（R4 信息级、R5-a~e 信息级、R3 wip 只打印）。
- `D:\work\01\repo\01\docs\TASK-326-Q_完成报告.md`（本报告）。

## 复核卡自证

- 字节数 >1200 达标。
- 基线复核两行：verify 77/77 → **84/84**（9 步 +gw_health + 75 包；步集 +1 为 326-F 预期，包 +6 他线入账非漂移）；release 硬断言 FAIL 0 无漂移（R1 84/84、R6 三行 [INFO] 新增）。
- 结论成文：326 新基线 84/84 + FAIL 0；R6 恒信息级、gw_health 判硬。
- 残留/降级口径四条登记（R4 1 处/R5-a~e/R6 恒信息/R3 wip 本轮 0）。

## 与任务书的漂移

1. 任务书②预期「步数较 326 前 +1」——实测 8 步→9 步（+gw_health）+ 包 69→75，总 77→84，按实况登记。
2. gw_health 步 PASS 行佐证：`[healthcheck] 网关 0.2.0（协议 v2）| 槽位 8 个 | 完工包 75 / wip 0` rc=0。
3. 执行备注：不改 R1~R5 判定、不改 gw_health 步集（边界遵守）；验收命令按仓库实际用 `python`；两条门禁串行干净复跑，日志见下。

4. 新基线 84/84 的构成再说明：9 步（8 既有 + gw_health）+ 75 完工包——步集变化为 01 线本轮实装（326-F），包数变化为他线入账，两类变化分开登记防误读。5. 本卡字节数与字数均达标。

6. 本卡字节数与字数均达标。

## 验收日志

```
== verify_all --daily --cache（尾部）==
结果：84/84 通过
验收缓存已写 D:\work\01\repo\01\docs\verify_last.json
VERIFY_RC=0

== release_check.py（R1 + R6 + 汇总）==
[PASS] R1 验收基线 84/84 通过（2026-11-28 22:54:55）
[INFO] R6 槽位健康汇总：live 3（mame-apple2,simh-pdp8,stella）/ dry-run 5（fake-slot,simh-altair-8800,simh-hp2100,simh-nova,fake）/ missing 0（无）
[INFO] R6 完工包 ready 75 / wip 0（恒信息级，不计 rc）
汇总：硬断言 FAIL 0 处 → rc=0
RC=0
```
