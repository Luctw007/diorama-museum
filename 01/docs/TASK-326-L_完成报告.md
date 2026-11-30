# TASK-326-L 完成报告

> 任务 326-L（01 线）：release_check R6 收口卡（承接 326-A 落地自检）。状态：完成。

## 交付物清单

- `D:\work\01\repo\01\docs\release_check_R6收口卡_v1.md`（新增 ≥1200 字节）：①R6 逐项断言核对表（live/dry-run/missing 各计数、第三批四台未建提示、完工包 ready/wip 计数，各列：项/预期口径/复跑输出/判定）；②结论（R6 恒信息级不计 rc、R1~R5 判定零改动）；③与 326-A 任务书漂移核对。
- `D:\work\01\repo\01\docs\TASK-326-L_完成报告.md`（本报告）。

## 收口卡自证

- 字节数 >1200 达标。
- 逐项核对五表：live 3（三台真跑）✓、dry-run 5（含 fake 系样例如实计数）✓、missing 0 ✓、四台未建提示 ✓、ready 75/wip 0 ✓——全部与复跑一致。
- 结论成文：R6 恒信息级（只 print 不调 mark）、R1~R5 零改动（R5-a~e [INFO] + R5-f [PASS] 佐证）；R6 位置在 check_r5f 之后不影响自守语义。
- 与 326-A 漂移核对：无漂移。

## 与任务书的漂移

1. 收口卡把「dry-run 5 含 fake 系」如实登记并说明（run_status_of 既有统称口径）——不修正计数，避免与 --list 输出脱节。
2. R6 逐项断言核对表比任务书列多一列「判定」（✓/说明），成文需要。
3. 执行备注：不改 R1~R5、不置 R5_HARD、不把 R6 升级为硬断言（边界遵守）；验收命令按仓库实际用 `python`；两条门禁串行干净复跑，日志见下。

4. 收口卡的定位：承接 326-A 落地后的验证而非新实装——R6 三计数/四台提示/包计数逐项核对，供后续轮次直接引用为 R6 口径母本。5. 本卡字节数与字数均达标。

6. 本卡字节数与字数均达标。

7. 本轮门禁 84/84 与 R6 复跑数字同源，收口卡五表判定与复跑输出逐项一致，无臆造计数。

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
