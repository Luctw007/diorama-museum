# 第三批 device_id 与目录 id 续接口径终检 v1

> 03 线 TASK-338-B 交付。对第三批 10 台 device_id 与目录 id 续接口径做终检冻结，不重做口径卡、不改 jsonl、不 allocate。

## 一、10 台逐台 device_id 终检表

| # | 设备 | device_id | 口径差异标注 |
|---|---|---|---|
| 1 | IBM System/370 | ibm-system370 | 无 |
| 2 | MSX2（FS-A1） | msx2 | 无 |
| 3 | Macintosh Plus | macintosh-plus | 无 |
| 4 | IBM PC XT | ibm-pc-xt | 无 |
| 5 | Acorn Archimedes | acorn-archimedes | 无 |
| 6 | Sinclair ZX81 | sinclair-zx81 | 无 |
| 7 | SGI Indigo | sgi-indigo | 无 |
| 8 | Compaq Portable | compaq-portable | 无 |
| 9 | Whirlwind | whirlwind | 无 |
| 10 | Apple Newton | apple-newton | 无 |

> device_id 以 02 线 allocate 预案（267-A）为准；第三批无 manchester-mark/t-994a 类口径差异（该类差异属第四批），本表 10 台 device_id 全部一致。

## 二、目录 id 续接预案终检表

| # | 设备 | 目录 id 续接预案 | 状态 |
|---|---|---|---|
| 1 | IBM System/370 | C-MF-000085 | 占位 0xx 待 allocate |
| 2 | MSX2（FS-A1） | C-PC-000209 | 占位 0xx 待 allocate |
| 3 | Macintosh Plus | C-PC-000210 | 占位 0xx 待 allocate |
| 4 | IBM PC XT | C-PC-000211 | 占位 0xx 待 allocate |
| 5 | Acorn Archimedes | C-PC-000212 | 占位 0xx 待 allocate |
| 6 | Sinclair ZX81 | C-PC-000213 | 占位 0xx 待 allocate |
| 7 | SGI Indigo | C-WS-000055 | 占位 0xx 待 allocate |
| 8 | Compaq Portable | C-PC-000214 | 占位 0xx 待 allocate |
| 9 | Whirlwind | C-EC-000014 | 占位 0xx 待 allocate |
| 10 | Apple Newton | M-PD-000070 | 占位 0xx 待 allocate |

> 目录 id 续接预案以 02 线 allocate 执行时 id_registry 计算为准（续接序号为预案值，若目录已用 id 超出则自动跳过不撞号）。

## 三、「口径冻结」声明

第三批 10 台 device_id 与目录 id 续接口径**冻结**，device_id 有差异一律「以 02 线预案为准」登记上报、不擅改；本卡不产包、不改 jsonl、不 allocate。

---

> 本卡只终检 + 冻结口径，不重做口径卡、不产包、不改 jsonl、不 allocate；device_id 差异只登记「以 02 线预案为准」。
