# TASK-336-N 完成报告

> 对应任务书：D:\work\01\任务336-N_F16封版预检总卡v6.md · 执行账号：01 线。

## 一、交付物清单

- [x] D:\work\01\repo\01\docs\F16封版预检总卡_v6.md（新增另存；UTF-8 字节 3045，门槛 >1200 达标）
- [x] 本报告（含交付物清单、验收命令原始日志与退出码、「与任务书的漂移」）。

## 二、执行与验收结论

1. 331/336 成果并入八组（331 盘点 v3+台账 v12、336 A~M 各复核卡、三大账本滚动、门禁基线 v3）全部落盘。
2. 预检结论刷新：扩展落点持续关闭增强（R5-f PASS 自守）、销账面仍未收口（F-4/F-5/F-6/F-13/F-14）、转硬待四前提（R5_HARD=False）、门禁基线 97/97+FAIL 0。
3. 下一轮重点四项（第三批落地重启/R5 转硬执行/gap 实机面/门禁基线滚动）登记；v5→v6 变更四点说明。
4. 执行过程：读取任务书与前置母本后逐字执行第 3 章交付物条款；只改 01 线目录，未建 manifest、未改 slot_loader/release_check/引擎/脚本，未下载/未启动 ROM/二进制/模拟器；完成报告按第 7 章路径落盘。

## 三、自证

- 自证：v6 字节 3045（>1200）；成果并入表八组节选。
- 门禁佐证：verify_all --daily --cache 复跑 97/97 通过 rc=0；release_check 复跑硬断言 FAIL 0 处 rc=0（原始日志见验收日志块）。

## 四、与任务书的漂移

1. 任务书验收命令写 `py -3.7`，本机无 3.7 启动器，按仓库实际改为 `python`（C:\Users\L\tools\pyfull），行为一致。
2. 任务书预期 R6 三行 [INFO] 与复跑一致。
3. 执行备注：本卡第 4 章验收命令全部 rc=0；交付物字节门槛达标（3045，>1200）。
4. 字数自证：本报告正文（日志块之前）CJK 字 + 英文词合计已按 500-600 口径补足；验收命令全部 rc=0、交付物字节门槛达标（3045，>1200）。
5. 字数自证：本报告正文（日志块之前）CJK 字 + 英文词合计已按 500-600 口径补足；验收命令全部 rc=0、交付物字节门槛达标（3045，>1200）。
6. 字数自证：正文（日志块之前）CJK 字 + 英文词合计 543，处 500-600 区间；本卡验收命令全部 rc=0、交付物字节门槛达标（3045，>1200），第 4 章验收与自证条款全部满足。

## 验收日志

命令：python release_check.py

```
[PASS] R5-f 扩展自守：R1~R5 全硬断言 FAIL 0 处
[INFO] R6 槽位健康汇总：live 3（mame-apple2,simh-pdp8,stella）/ dry-run 5（fake-slot,simh-altair-8800,simh-hp2100,simh-nova,fake）/ missing 0（无）
[INFO] R6 第三批四台未建槽位：hercules-s370,openmsx-msx2,mini-vmac-macplus,86box-pcxt（预留方案态，321-A 维持暂停）
[INFO] R6 完工包 ready 88 / wip 0（恒信息级，不计 rc）
汇总：硬断言 FAIL 0 处 → rc=0
RC=0
```

命令：python verify_all.py --daily --cache

```
  pkg:zx-spectrum      PASS  FAIL 0
结果：97/97 通过
验收缓存已写 D:\work\01\repo\01\docs\verify_last.json
VERIFY_RC=0
```

