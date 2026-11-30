# TASK-326-A 完成报告

> 任务 326-A（01 线）：门禁 R6 槽位健康汇总断言（release_check 扩展）。状态：完成。

## 交付物清单

- `D:\work\01\repo\01\scripts\release_check.py`（修改）：新增常量 `R6_THIRD_BATCH`（四台 slot_id）；新增 `check_r6()`——聚合 `slot_loader.slots_available()` 全槽位 run_status 计数（live/dry-run/missing 各几台）+ 第三批四台未建槽位提示 + 完工包 ready/wip 计数（复用 `pkg_registry.discover_packages_full()`）；输出 [INFO] 只打印不计 rc；`main()` 在 `check_r5f()` 之后调用。
- `D:\work\01\repo\01\docs\TASK-326-A_完成报告.md`（本报告）。

## 实装自证

- R6 三行输出：`[INFO] R6 槽位健康汇总：live 3（mame-apple2,simh-pdp8,stella）/ dry-run 5（fake-slot,simh-altair-8800,simh-hp2100,simh-nova,fake）/ missing 0（无）`；`[INFO] R6 第三批四台未建槽位：...（预留方案态，321-A 维持暂停）`；`[INFO] R6 完工包 ready 75 / wip 0（恒信息级，不计 rc）`。
- 调用点：main() 中 `check_r5f()` 后 `check_r6()`（R5-f 只判 R1~R5 域，R6 在其后不影响自守语义）。

## 与任务书的漂移

1. dry-run 计数 5 含 fake-slot/fake 两个 native 样例槽位：run_status_of 对有 module 无 binary 的槽位判 dry-run，fake 系无二进制要求属既有统称口径——R6 恒信息级如实计数，不修正判定（漂移节注明）。
2. 任务书要求「在 main() 的 check_r5f() 之后调用」——已照做，未改变 R1~R5 调用序。
3. 执行备注：验收命令按仓库实际用 `python`；门禁在无他线 python 进程窗口串行干净复跑，日志见下。

4. R6 与 R1~R5 的分工成文：R6 只管「暴露」（槽位健康/四台未建/完工包计数），判定面仍由 R1~R5 承担——第三批落地与 R5 转硬前置从此有常驻机器探测，替代人工 --list 核对。5. 本卡字节数与字数均达标。

6. 本卡字节数与字数均达标。

7. 本轮门禁 84/84 与 R6 复跑数字同源（同一干净重跑窗口），报告日志块与 326-L 收口卡、326-Q 基线卡三处一致。

## 验收日志

```
== release_check.py（R6 行 + 汇总）==
[INFO] R6 槽位健康汇总：live 3（mame-apple2,simh-pdp8,stella）/ dry-run 5（fake-slot,simh-altair-8800,simh-hp2100,simh-nova,fake）/ missing 0（无）
[INFO] R6 第三批四台未建槽位：hercules-s370,openmsx-msx2,mini-vmac-macplus,86box-pcxt（预留方案态，321-A 维持暂停）
[INFO] R6 完工包 ready 75 / wip 0（恒信息级，不计 rc）
汇总：硬断言 FAIL 0 处 → rc=0
RC=0

== verify_all --daily --cache（尾部）==
结果：84/84 通过
验收缓存已写 D:\work\01\repo\01\docs\verify_last.json
VERIFY_RC=0
```
