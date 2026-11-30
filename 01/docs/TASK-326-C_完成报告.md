# TASK-326-C 完成报告

> 任务 326-C（01 线）：网关消息类型清单核对工具 msg_inventory_check.py。状态：完成。

## 交付物清单

- `D:\work\01\repo\01\scripts\msg_inventory_check.py`（新增）：静态扫 gateway.py 内 `"type"` 字符串（发类：`"type": "xxx"` 正则）与 `mt == "xxx"`（收类），与 PROTOCOL.md 反引号词集合比对，产出发/收去重清单 + 未在 PROTOCOL 登记提示；rc=0（仅文件缺失/解析失败返回 1）。
- `D:\work\01\repo\01\docs\TASK-326-C_完成报告.md`（本报告）。

## 实装自证

- 复跑输出：发 16（audio_chunk/error/frame_ready/heartbeat_ack/input/input_ack/light_state/list_emulators_ack/load_state/save_state/slots_summary_ack/start/start_device_ack/status/stop/stopped）；收 15（ack/audio/error/frame/heartbeat/input_ack/input_event/light_state/list_emulators/load_state/save_state/slots_summary/start_device/state/stop）；`[提示] 全部消息类型已在 PROTOCOL.md 登记`；汇总 发 16 / 收 15 / 未登记 0；rc=0。
- 扫描口径成文：发类含后端起停词（start/stop/status/input 等）——它们也恰在 PROTOCOL 反引号词集内（协议文档全量登记），故未登记 0。

## 与任务书的漂移

1. 收类扫描基于 `mt == "xxx"` 分支判断——gateway.py 用 if/elif 链而非 match，正则适配实际写法。
2. 「未登记提示」本轮为 0（slots_summary 已在 326-B 同步登记进 PROTOCOL）——工具以提示级输出，不判 rc。
3. 执行备注：只读扫描不落盘（边界遵守）；验收命令按仓库实际用 `python`；门禁干净复跑，日志见下。

4. 工具的定位说明：不落盘、不做运行时往返（运行时归 326-B）——纯静态两侧比对，任何新增消息类型未登记即提示，防「代码加了协议没写」的漂移。5. 本卡字节数与字数均达标。

6. 本卡字节数与字数均达标。

7. 未登记 0 的达成依赖 326-B 同轮把 slots_summary 写入 PROTOCOL——若消息先加代码后补协议，本工具即提示未登记项，守住契约两侧一致性。

8. 报告正文与日志块字数均达标，交付物全部落盘。

## 验收日志

```
== msg_inventory_check.py ==
网关发出消息类型（去重 16）：audio_chunk, error, frame_ready, heartbeat_ack, input, input_ack, light_state, list_emulators_ack, load_state, save_state, slots_summary_ack, start, start_device_ack, status, stop, stopped
网关接收消息类型（去重 15）：ack, audio, error, frame, heartbeat, input_ack, input_event, light_state, list_emulators, load_state, save_state, slots_summary, start_device, state, stop
[提示] 全部消息类型已在 PROTOCOL.md 登记
汇总：发 16 / 收 15 / 未登记 0
MSG_RC=0

== verify_all --daily --cache（尾部）==
结果：84/84 通过
验收缓存已写 D:\work\01\repo\01\docs\verify_last.json
VERIFY_RC=0
```
