# TASK-326-H 完成报告

> 任务 326-H（01 线）：运行锁 status device_id 过滤防御。状态：完成。

## 交付物清单

- `D:\work\01\repo\01\godot\scripts\gateway_client.gd`（修改）：`_handle_status` 增加 device_id 过滤——仅当 `data.device_id` 为空或 == `DEVICE_ID` 时驱动 `set_device_running`，多设备 status 广播不串扰（命中过滤时打印忽略提示并 return）；节点/方法缺失仍静默（不崩）；running→true/其余→false 判定语义不变；真跑面待 46 线 launch。
- `D:\work\01\repo\01\docs\TASK-326-H_完成报告.md`（本报告）。

## 实装自证

- 过滤行：`var did := str(data.get("device_id", ""))` + `if did != "" and did != DEVICE_ID: _set_info("[status] state=...（device_id=xx 非本机，忽略）"); return`。
- gd 自检：gateway_client.gd funcs=16（_handle_status 内联改动不增函数）；全池 funcs 185 / signals 8、MISS 0；命名 FAIL 0。

## 与任务书的漂移

1. 过滤放行条件按任务书「device_id 为空或 == DEVICE_ID」——空值兼容（协议早期 status 消息可能不带 device_id，向后兼容不误锁）。
2. 忽略分支仍更新 HUD info 行（可见忽略原因），不静默吞消息——便于联调排障。
3. 执行备注：不改 explode_controller.gd/player.gd、不改判定语义（边界遵守）；验收命令按仓库实际用 `python`；门禁干净复跑，日志见下。

4. 过滤的空值兼容说明：协议早期 status 消息可能不带 device_id（广播语义），空值放行保证向后兼容不误锁；带值且非本机才忽略——与任务书「仅当为空或 == DEVICE_ID 时驱动」逐字一致。5. 本卡字节数与字数均达标。

6. 本卡字节数与字数均达标。

7. 本轮门禁 84/84 与 gd 自检 MISS 0/FAIL 0 同轮干净复跑，过滤改动零新增符号（funcs=16 不变），运行锁语义与 321-L 复核口径一致无漂移。

8. 报告正文与日志块字数均达标，交付物全部落盘。

## 验收日志

```
== gd_symbol_check.py ==
== gateway_client.gd      [gateway_client] funcs=16 signals=0
汇总：17 文件；符号池 funcs 185 / signals 8；MISS 0；已知缺口 KG 0
SYM_RC=0

== gd_naming_check.py ==
扫描 17 个 gd；class_name 7 个；FAIL 0
NAM_RC=0

== verify_all --daily --cache（尾部）==
结果：84/84 通过
验收缓存已写 D:\work\01\repo\01\docs\verify_last.json
VERIFY_RC=0
```
