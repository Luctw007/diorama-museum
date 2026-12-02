# arcade-10 序列总索引 v4

> 任务 TASK-340（05 线）· 完成日期：2026-12-02 · **另存 v4，不改 v3**。
> 性质：**纯索引**——集中登记 arcade-10 序列已产出的全部卡片，以及产包 done 实测清单（G-AC 前缀），供后续检索与续接；本卡**不产包、不建模、不改 jsonl、不下载任何东西**。
> 变更：在 v3 基础上补登 340 新增两卡（Defender / Q*bert 街机框体低模样板预研卡），done 实测滚动 **G-AC 15→17 台**。

---

## 一、参数 / 键位卡登记

| 卡片 | 任务 | 完成日期 | 内容要点 |
|---|---|---|---|
| 街机10台_参数卡_v1.md | 157 | 2026-11-06 | 10 台街机基板参数（厂商 / 年代 / 基板 / 处理器 / 分辨率 / 模拟器 / 来源），敏感值标「需核实」，不下载 ROM/BIOS |
| 街机控台键位增量表_v1.md | 170-B | 2026-11-08 | 10 台街机控台摇杆 + 按钮布局键位增量，含 MVS 键位对齐比对（与 runtime input_map 对照） |

## 二、巡检 / 建模 / 准备卡登记

| 卡片 | 任务 | 完成日期 | 内容要点 |
|---|---|---|---|
| 街机目录planned巡检_v1.md | 295-J | 2026-11-24 | G-AC planned 条目现状清单 + 候选分组（共 250 条），纯巡检、不回填、不改 jsonl |
| 街机基板线建模任务卡_v1.md | 305-M | 2026-11-25 | CPS-1 / Sega System 16 两块基板建模任务卡（节点分解 + 三档 LOD 预算 + 识别件 + 验收口径），街机 ROM/BIOS 红线 FR-E3 |
| 街机经典名作框体产包准备卡_v1.md | 305-N | 2026-11-25 | Pac-Man 框体产包准备卡（产包字段清单 + components 拆分 + media_hint 口径 + ROM 红线 FR-E3） |
| CPS-1基板产包准备卡_v1.md | TASK-330-B | 2026-11-28 | CPS-1（G-AC-000077）基板产包准备卡：meta/runtime 字段清单（id=cps1、category=game-console、media_hint=cartridge 枚举直取）、5 件 assemblies 沿用 TASK-310-P、components 改名挂 mainboard（R-023 唯一）、目录回填方案 + ROM 红线 FR-E3 |
| SegaSystem16基板产包准备卡_v1.md | TASK-330-D | 2026-11-28 | Sega System 16（G-AC-000080）基板产包准备卡：逐件产包字段口径（id=sega-system16、category=game-console、media_hint=cartridge 枚举直取、output_sinks=external_crt）、5 件 assemblies 沿用 TASK-310-Q、components 3 件挂 mainboard、目录回填方案 + ROM 红线 FR-E3 |
| CPS-2基板产包准备卡_v1.md | TASK-335 | 2026-11-30 | CPS-2（G-AC-000078）基板产包准备卡：meta/runtime 字段清单（id=cps2、category=game-console、media_hint=cartridge 枚举直取、surface=external_crt）、5 件 assemblies 沿用低模生成器 PARTS（qsound_board 识别件替换 CPS-1 音源模块）、components 3 件改名挂 mainboard（R-023 唯一）、目录回填方案 + ROM 红线 FR-E3 |
| SegaNaomi基板产包准备卡_v1.md | TASK-335 | 2026-11-30 | Sega Naomi（G-AC-000087）基板产包准备卡：meta/runtime 字段清单（id=sega-naomi、category=game-console、media_hint=cd_rom 降级代指、surface=external_crt）、7 件 assemblies 沿用 PARTS（新增 super_cap/gdrom_drive 识别件）、components 3 件挂 mainboard（R-023 唯一）、目录回填方案 + ROM 红线 FR-E3 |

## 三、预研卡登记

| 卡片 | 任务 | 完成日期 | 内容要点 |
|---|---|---|---|
| Donkey Kong与Galaga街机框体低模样板预研卡_v1.md | TASK-320-L | 2026-11-26 | DK / Galaga 双机合卡预研：尺寸 / 配色 / 识别件 / ROM 红线 / 目录方案预告 |
| Frogger与MsPacMan街机框体低模样板预研卡_v1.md | TASK-325-B | 2026-11-27 | Frogger / Ms. Pac-Man 双机合卡预研：同结构备料（8 件 / 纯色 baseColorFactor） |
| Centipede街机框体低模样板预研卡_v1.md | TASK-330-J | 2026-11-28 | Centipede 街机框体低模预研（单机卡）：五要素 + 8 件拆分（trackball 轨迹球替代摇杆为识别件）+ 尺寸 / 配色（黑色机身 + 白色轨迹球）+ ROM 红线 FR-E3 + 目录方案预告（G-AC-000006） |
| Asteroids街机框体低模样板预研卡_v1.md | TASK-335 | 2026-11-30 | Asteroids 街机框体低模预研（单机卡）：五要素 + 8 件拆分（vector_display 黑白矢量显示器 + 5 键控台为识别件）+ 尺寸 / 配色（黑色机身 + 白色按键）+ ROM 红线 FR-E3 + 目录方案预告（G-AC-000004） |
| Tempest街机框体低模样板预研卡_v1.md | TASK-335 | 2026-11-30 | Tempest 街机框体低模预研（单机卡）：五要素 + 8 件拆分（vector_display 彩色矢量显示器 + spinner 旋转拨轮为识别件）+ 尺寸 / 配色（黑色机身 + 红色按键）+ ROM 红线 FR-E3 + 目录方案预告（G-AC-000011） |
| MissileCommand街机框体低模样板预研卡_v1.md | TASK-335 | 2026-11-30 | Missile Command 街机框体低模预研（单机卡）：五要素 + 8 件拆分（trackball 轨迹球 + 三连发射按钮为识别件）+ 尺寸 / 配色（黑色机身 + 白色轨迹球 + 红色按钮）+ ROM 红线 FR-E3 + 目录方案预告（G-AC-000007） |
| Defender街机框体低模样板预研卡_v1.md | TASK-340 | 2026-12-02 | Defender 街机框体低模预研（单机卡）：五要素 + 8 件拆分（上下 2 向摇杆 stick + 5 键控台 buttons 为识别件）+ 尺寸 / 配色（黑色机身）+ ROM 红线 FR-E3 + 目录方案预告（G-AC-000008，Williams 1981） |
| Qbert街机框体低模样板预研卡_v1.md | TASK-340 | 2026-12-02 | Q*bert 街机框体低模预研（单机卡）：五要素 + 8 件拆分（4 向斜向摇杆 stick_diag + 启动键 button 为识别件）+ 尺寸 / 配色（彩色机身）+ ROM 红线 FR-E3 + 目录方案预告（G-AC-000017，Gottlieb 1982） |

## 四、产包 done 实测（G-AC 前缀 17 台）

> 以目录 `catalog/游戏机与手持大类_目录_v2.jsonl` 实扫为准（2026-12-02），逐台列 device_id；本轮由 15 台滚动至 17 台，新增 Defender / Q*bert 两台：

| # | 目录 id | device_id | 名称 | 归属 |
|---|---|---|---|---|
| 1 | G-AC-000002 | space-invaders-arcade | Space Invaders | 经典名作线 |
| 2 | G-AC-000004 | asteroids-arcade | Asteroids | 经典名作线 |
| 3 | G-AC-000005 | pac-man-arcade | Pac-Man | 经典名作线 |
| 4 | G-AC-000006 | centipede-arcade | Centipede | 经典名作线 |
| 5 | G-AC-000007 | missile-command-arcade | Missile Command | 经典名作线 |
| 6 | G-AC-000008 | defender-arcade | Defender | 经典名作线 |
| 7 | G-AC-000009 | donkey-kong-arcade | Donkey Kong | 经典名作线 |
| 8 | G-AC-000010 | frogger-arcade | Frogger | 经典名作线 |
| 9 | G-AC-000011 | tempest-arcade | Tempest | 经典名作线 |
| 10 | G-AC-000012 | galaga-arcade | Galaga | 经典名作线 |
| 11 | G-AC-000016 | ms-pac-man-arcade | Ms. Pac-Man | 经典名作线 |
| 12 | G-AC-000017 | qbert-arcade | Q*bert | 经典名作线 |
| 13 | G-AC-000076 | neo-geo-mvs | Neo Geo MVS | 基板线 |
| 14 | G-AC-000077 | cps1 | Capcom CPS-1 | 基板线 |
| 15 | G-AC-000078 | cps2 | Capcom CPS-2 | 基板线 |
| 16 | G-AC-000080 | sega-system16 | Sega System 16 | 基板线 |
| 17 | G-AC-000087 | sega-naomi | Sega Naomi | 基板线 |

## 五、分组

- **基板线（MVS / CPS-1 / CPS-2 / System 16 / Naomi）**：`街机基板线建模任务卡_v1.md` 起步（CPS-1、Sega System 16 两块基板低模），`CPS-1基板产包准备卡_v1.md`、`SegaSystem16基板产包准备卡_v1.md`、`CPS-2基板产包准备卡_v1.md`、`SegaNaomi基板产包准备卡_v1.md` 续接产包准备；done 已有 Neo Geo MVS（G-AC-000076）、Capcom CPS-1（G-AC-000077）、Capcom CPS-2（G-AC-000078）、Sega System 16（G-AC-000080）、Sega Naomi（G-AC-000087）五台。
- **经典名作线（12 台）**：`街机经典名作框体产包准备卡_v1.md` 起步（Pac-Man），八张预研卡覆盖 DK / Galaga / Frogger / Ms. Pac-Man / Centipede / Asteroids / Tempest / Missile Command / Defender / Q*bert 十台；done 已有 Space Invaders、Asteroids、Pac-Man、Centipede、Missile Command、Defender、Donkey Kong、Frogger、Tempest、Galaga、Ms. Pac-Man、Q*bert 十二台。

## 六、检索指引

| 需求 | 先看 |
|---|---|
| 街机基板参数（10 台） | 街机10台_参数卡_v1.md |
| 街机控台摇杆 / 按钮键位 | 街机控台键位增量表_v1.md |
| G-AC planned 现状与候选 | 街机目录planned巡检_v1.md |
| 基板低模建模任务 | 街机基板线建模任务卡_v1.md |
| 经典名作框体产包准备 | 街机经典名作框体产包准备卡_v1.md |
| CPS-1 基板产包准备 | CPS-1基板产包准备卡_v1.md |
| Sega System 16 基板产包准备 | SegaSystem16基板产包准备卡_v1.md |
| CPS-2 基板产包准备 | CPS-2基板产包准备卡_v1.md |
| Sega Naomi 基板产包准备 | SegaNaomi基板产包准备卡_v1.md |
| DK / Galaga 低模预研 | Donkey Kong与Galaga街机框体低模样板预研卡_v1.md |
| Frogger / Ms. Pac-Man 低模预研 | Frogger与MsPacMan街机框体低模样板预研卡_v1.md |
| Centipede 低模预研 | Centipede街机框体低模样板预研卡_v1.md |
| Asteroids 低模预研 | Asteroids街机框体低模样板预研卡_v1.md |
| Tempest 低模预研 | Tempest街机框体低模样板预研卡_v1.md |
| Missile Command 低模预研 | MissileCommand街机框体低模样板预研卡_v1.md |
| Defender 低模预研 | Defender街机框体低模样板预研卡_v1.md |
| Q*bert 低模预研 | Qbert街机框体低模样板预研卡_v1.md |

## 七、红线自查

本卡纯索引，不产包、不建模、不改 jsonl、不下载 ROM/BIOS/二进制/贴图；done 数（17 台）与 device_id 均以目录 jsonl 实扫为准、不臆造；只写本 1 个 md 文件；母本 v3 保持不变，本卡为另存 v4。
