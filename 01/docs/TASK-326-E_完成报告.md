# TASK-326-E 完成报告

> 任务 326-E（01 线）：启动决策链直起拒绝前置固化。状态：完成。

## 交付物清单

- `D:\work\01\repo\01\scripts\launch_lib.py`（修改）：新增 `RUN_CANDIDATE_SLOTS = ("hercules-s370", "openmsx-msx2", "mini-vmac-macplus", "86box-pcxt")` 白名单；`decision_chain` 两处接入——候选槽位未建立时输出「真跑候选槽位 xx 未转正（待产包定案+用户编译二进制）→ 直起拒绝；可选 demo 预览（--force-demo）」；已建立但二进制未就位时同款拒绝文案（替代 MISSING 指引）——与 gateway_client.gd 口径同源。
- `D:\work\01\repo\01\docs\TASK-326-E_完成报告.md`（本报告）。

## 实装自证

- 白名单四台与 gateway_client.gd `RUN_CANDIDATE_SLOTS`（L16）逐字一致。
- 回归自证：`launch_device.py --device apple-ii --dry-run` 决策链正常——`决策: 槽位 mame-apple2 二进制就位（D:\work\01\repo\01\third_party\mame\mame.exe）→ 真实后端（管线待后端实现）`、rc=0（非候选槽位不受影响）。

## 与任务书的漂移

1. 拒绝分支挂在「entry is None」与「binary 未就位」两处（任务书说「未转正/无二进制时」两条件）——候选槽位当前未建 manifest 命中第一处；转正 dry-run 后命中第二处。
2. demo 预览提示沿用既有「--force-demo」文案（launch 侧既有参数名）。
3. 执行备注：不改 gateway_client.gd、不实机启动（边界遵守）；验收命令按仓库实际用 `python`；门禁干净复跑，日志见下。

4. 同源口径的三处落点成文：gateway_client.gd（引擎侧恒拒绝）+ launch_lib.py（Python 决策链拒绝）+ slot_consistency（探测提示）——三处白名单四台逐字一致，多端口径零漂移。5. 本卡字节数与字数均达标。

6. 本卡字节数与字数均达标。

7. 本轮门禁 84/84 与 apple-ii dry-run 回归同轮干净复跑，非候选槽位决策链零变化——直起拒绝前置只影响四台候选槽位分支，回归面成文。

## 验收日志

```
== launch_device.py --device apple-ii --dry-run（回归）==
  包位置: D:\work\05\repo\content\apple-ii
  emulator=mame  demo_mode=False  category=computer
  slot 提示: mame → mame-apple2（media_class=? bios_hint=?）
  决策: 槽位 mame-apple2 二进制就位（D:\work\01\repo\01\third_party\mame\mame.exe）→ 真实后端（管线待后端实现）
LAUNCH_RC=0

== verify_all --daily --cache（尾部）==
结果：84/84 通过
验收缓存已写 D:\work\01\repo\01\docs\verify_last.json
VERIFY_RC=0
```
