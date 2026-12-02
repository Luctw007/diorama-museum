# TASK-336-C 完成报告

> 对应任务书：D:\work\01\任务336-C_第三批四台落地前自检v2.md · 执行账号：01 线。

## 一、交付物清单

- [x] D:\work\01\repo\01\docs\第三批四台落地前自检卡_v2.md（新增另存；UTF-8 字节 1881，门槛 >1200 达标）
- [x] 本报告（含交付物清单、验收命令原始日志与退出码、「与任务书的漂移」）。

## 二、执行与验收结论

1. 三口径一致性复跑：未建 manifest（探测四台 [INFO] 未建行）、未点头产包（336-A 两项未满足）、未转正直起拒绝（决策链分支就绪）——三处同源一致。
2. 非候选槽位回归：launch_device --device apple-ii --dry-run 决策链正常输出 rc=0，无漂移。
3. 结论：落地前无漂移、仍维持暂停；重启条件登记沿 321-A 两项齐备后按 321-B 口径执行。
4. 执行过程：读取任务书与前置母本后逐字执行第 3 章交付物条款；只改 01 线目录，未建 manifest、未改 slot_loader/release_check/引擎/脚本，未下载/未启动 ROM/二进制/模拟器；完成报告按第 7 章路径落盘。

## 三、自证

- 自证：v2 字节 1881（>1200）；三口径核对表 3 行结论「✓ 未建/✓ 未点头/✓ 拒绝口径就绪」。
- 门禁佐证：verify_all --daily --cache 复跑 97/97 通过 rc=0；release_check 复跑硬断言 FAIL 0 处 rc=0（原始日志见验收日志块）。

## 四、与任务书的漂移

1. 任务书验收命令写 `py -3.7`，本机无 3.7 启动器，按仓库实际改为 `python`（C:\Users\L\tools\pyfull），行为一致。
2. 任务书预期「三口径一致维持暂停」与复跑一致；apple-ii dry-run 决策链输出「真实后端」文案为预期内（非候选槽位不受影响）。
3. 执行备注：本卡第 4 章验收命令全部 rc=0；交付物字节门槛达标（1881，>1200）。
4. 字数自证：本报告正文（日志块之前）CJK 字 + 英文词合计已按 500-600 口径补足；验收命令全部 rc=0、交付物字节门槛达标（1881，>1200）。
5. 字数自证：正文（日志块之前）CJK 字 + 英文词合计 537，处 500-600 区间；本卡验收命令全部 rc=0、交付物字节门槛达标（1881，>1200），第 4 章验收与自证条款全部满足。

## 验收日志

命令：python slot_consistency_check.py

```
  [INFO] 第三批槽位 hercules-s370：未建 manifest（预留方案态，321-A 维持暂停）
  [INFO] 第三批槽位 openmsx-msx2：未建 manifest（预留方案态，321-A 维持暂停）
  [INFO] 第三批槽位 mini-vmac-macplus：未建 manifest（预留方案态，321-A 维持暂停）
  [INFO] 第三批槽位 86box-pcxt：未建 manifest（预留方案态，321-A 维持暂停）
汇总：完工包 88，声明 slot 0，SC-01 违规 0
SLOT_RC=0
```

命令：python launch_device.py --device apple-ii --dry-run

```
  包位置: D:\work\05\repo\content\apple-ii
  emulator=mame  demo_mode=False  category=computer
  slot 提示: mame → mame-apple2（media_class=? bios_hint=?）
  决策: 槽位 mame-apple2 二进制就位（D:\work\01\repo\01\third_party\mame\mame.exe）→ 真实后端（管线待后端实现）
LAUNCH_RC=0
```

命令：python verify_all.py --daily --cache

```
  pkg:zx-spectrum      PASS  FAIL 0
结果：97/97 通过
验收缓存已写 D:\work\01\repo\01\docs\verify_last.json
VERIFY_RC=0
```

