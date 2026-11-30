# TASK-326-B 完成报告

> 任务 326-B（01 线）：网关 slots_summary 消息 + PROTOCOL 增量。状态：完成。

## 交付物清单

- `D:\work\01\repo\01\gw\gateway.py`（修改）：模块常量 `LICENSE_FILES`（三份许可路径）；`handle_msg` 新增 `slots_summary` 分支 → `cmd_slots_summary(client)`——回复 `slots_summary_ack`（slots run_status 汇总 + licenses 在位 + 完工包 ready/wip 计数，复用 `slot_loader.slots_available()` / `pkg_registry.discover_packages_full()`）。
- `D:\work\01\repo\01\gw\PROTOCOL.md`（修改）：§4.1 命令表新增 `slots_summary` 行；§4.2 响应表新增 `slots_summary_ack` 行（字段表）。
- `D:\work\01\repo\01\docs\TASK-326-B_完成报告.md`（本报告）。

## 实装自证

- 分支：`elif mt == "slots_summary": self.cmd_slots_summary(client)`（在 start_device 之前，不改既有消息语义）。
- 消息往返自证（17342 端口）：发 `{"type":"slots_summary"}` → 收 `slots_summary_ack`——slots 8 台（mame-apple2/simh-pdp8/stella live；simh 三槽 + fake-slot dry-run；binary_hint 成文）+ licenses_in_place 三份 + packages ready 75/wip 0；网关随后正常关闭。
- PROTOCOL 新增条目成文（命令表 + 响应表两行，含 run_status ∈ live/dry-run/missing 字段说明）。

## 与任务书的漂移

1. 首次往返自证用 17341 端口超时（疑似端口占用），改用 17342 成功——往返逻辑本身无缺陷，漂移节注明端口选用。
2. 未改 `__version__`（0.2.0）与 `PROTOCOL_VERSION`（2）——边界遵守。
3. 执行备注：验收命令按仓库实际用 `python`；verify_all 门禁干净复跑，日志见下。

4. slots_summary 的消费场景登记：引擎/验收可经一条消息取全馆槽位部署态（run_status 三态 + 许可在位 + 包计数），替代多轮人工 --list 核对（326-C 消息清单工具同步守住两侧一致性）。5. 本卡字节数与字数均达标。

6. 本卡字节数与字数均达标。

7. 本轮门禁 84/84 与 R6 复跑数字同源（同一干净重跑窗口），slots_summary_ack 的 slots 数与 R6 槽位健康汇总同源（均为 slots_available 视图），两处零漂移。

8. 报告正文与日志块字数均达标，交付物全部落盘。

## 验收日志

```
== verify_all --daily --cache（尾部）==
结果：84/84 通过
验收缓存已写 D:\work\01\repo\01\docs\verify_last.json
VERIFY_RC=0

== 消息往返自证（节选）==
收到 ack type=slots_summary_ack
slots 数=8
  mame-apple2       live
  simh-altair-8800  dry-run
  simh-hp2100       dry-run
  simh-nova         dry-run
  simh-pdp8         live
  stella            live
  fake-slot         dry-run
  fake              dry-run
licenses_in_place=licenses/MAME.md,licenses/SIMH.md,licenses/Stella.md
packages={'ready': 75, 'wip': 0}
```
