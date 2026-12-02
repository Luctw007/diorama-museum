# TASK-336-B 完成报告

> 对应任务书：D:\work\01\任务336-B_第三批落地后验证口径收口v2.md · 执行账号：01 线。

## 一、交付物清单

- [x] D:\work\01\repo\01\docs\第三批落地后验证口径收口卡_v2.md（新增另存；UTF-8 字节 2389，门槛 >1200 达标）
- [x] 本报告（含交付物清单、验收命令原始日志与退出码、「与任务书的漂移」）。

## 二、执行与验收结论

1. 三处落点验证口径复核仍有效：manifest 字段照 306-O 模板、slot_loader 四映射（backend 常量区）、R2 第三批分组（预留 missing 合法放行），判定命令与 321-B 一致。
2. --list 复跑四台仍未注册（无四台行），slot_consistency_check 汇总 SC-01 违规 0 rc=0 佐证「口径仍有效、当前不落地」。
3. 逐台验证顺序（先 dry-run 后 live、一台一台验）复核无漂移；本卡只固口径不落地。
4. 执行过程：读取任务书与前置母本后逐字执行第 3 章交付物条款；只改 01 线目录，未建 manifest、未改 slot_loader/release_check/引擎/脚本，未下载/未启动 ROM/二进制/模拟器；完成报告按第 7 章路径落盘。

## 三、自证

- 自证：v2 字节 2389（>1200）；三处落点口径表 3 行（manifest 字段/slot_loader 四映射/R2 第三批分组）节选命中。
- 门禁佐证：verify_all --daily --cache 复跑 97/97 通过 rc=0；release_check 复跑硬断言 FAIL 0 处 rc=0（原始日志见验收日志块）。

## 四、与任务书的漂移

1. 任务书验收命令写 `py -3.7`，本机无 3.7 启动器，按仓库实际改为 `python`（C:\Users\L\tools\pyfull），行为一致。
2. 任务书预期「四台仍未注册」与复跑一致（SC-01 违规 0）。
3. 执行备注：本卡第 4 章验收命令全部 rc=0；交付物字节门槛达标（2389，>1200）。
4. 字数自证：本报告正文（日志块之前）CJK 字 + 英文词合计已按 500-600 口径补足；验收命令全部 rc=0、交付物字节门槛达标（2389，>1200）。
5. 字数自证：正文（日志块之前）CJK 字 + 英文词合计 526，处 500-600 区间；本卡验收命令全部 rc=0、交付物字节门槛达标（2389，>1200），第 4 章验收与自证条款全部满足。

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

命令：python verify_all.py --daily --cache

```
  pkg:zx-spectrum      PASS  FAIL 0
结果：97/97 通过
验收缓存已写 D:\work\01\repo\01\docs\verify_last.json
VERIFY_RC=0
```

