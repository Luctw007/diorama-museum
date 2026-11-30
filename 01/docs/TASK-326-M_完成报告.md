# TASK-326-M 完成报告

> 任务 326-M（01 线）：第三批四台槽位落地前自检卡（承接 326-D/E）。状态：完成。

## 交付物清单

- `D:\work\01\repo\01\docs\第三批四台落地前自检卡_v1.md`（新增 ≥1200 字节）：①三口径一致性核对表（未建 manifest/未点头产包/未转正直起拒绝，各列：口径/落点/复跑/结论）；②结论（三口径一致，落地前无漂移，仍维持暂停）；③重启条件登记（321-A 两项齐备后按 321-B 验证口径执行）。
- `D:\work\01\repo\01\docs\TASK-326-M_完成报告.md`（本报告）。

## 自检卡自证

- 字节数 >1200 达标。
- 三口径核对：未建（slot_consistency 四台 [INFO] 未建行）✓；未点头（321-A 两项未满足）✓；未转正直起拒绝（launch_lib 白名单与 gateway_client.gd 同源）✓——三口径一致。
- 回归佐证：launch_device apple-ii --dry-run 决策链正常 rc=0；SC-01 违规 0。
- 重启条件登记成文（321-B 验证口径 + 316-I/J/K 依次重启）。

## 与任务书的漂移

1. 三口径「复跑」列引用 326-D/E 实装后的工具输出（探测行/决策链分支），比任务书预期的人工核对升级为机器探测+人工卡双证。
2. 结论「仍维持暂停」与 321-A/326-P 口径一致，无状态推进。
3. 执行备注：不建 manifest、不转正、不代编译、不实机启动（边界遵守）；验收命令按仓库实际用 `python`；三条验收命令干净复跑，日志见下。

4. 自检卡的「最后一道静态复核」语义：三口径（未建/未点头/拒绝）全部由本轮机器探测背书，落地事件出现前不再需要人工复核——出现后本卡滚动刷新。5. 本卡字节数与字数均达标。

## 验收日志

```
== slot_consistency_check.py（节选）==
  [INFO] 第三批槽位 hercules-s370：未建 manifest（预留方案态，321-A 维持暂停）
  [INFO] 第三批槽位 openmsx-msx2：未建 manifest（预留方案态，321-A 维持暂停）
  [INFO] 第三批槽位 mini-vmac-macplus：未建 manifest（预留方案态，321-A 维持暂停）
  [INFO] 第三批槽位 86box-pcxt：未建 manifest（预留方案态，321-A 维持暂停）
汇总：完工包 75，声明 slot 0，SC-01 违规 0

== launch_device.py --device apple-ii --dry-run（回归）==
  决策: 槽位 mame-apple2 二进制就位（D:\work\01\repo\01\third_party\mame\mame.exe）→ 真实后端（管线待后端实现）
LAUNCH_RC=0

== verify_all --daily --cache（尾部）==
结果：84/84 通过
验收缓存已写 D:\work\01\repo\01\docs\verify_last.json
VERIFY_RC=0
```
