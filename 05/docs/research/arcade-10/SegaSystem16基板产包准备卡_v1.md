# Sega System 16 基板产包准备卡 v1

> 任务 TASK-330-D（05 线）· 完成日期：2026-11-28。
> 性质：**纯准备卡**——TASK-310-Q 已完成 `sega-system16` 街机基板低模样板 5 件 gltf（见 `content/sega-system16/assemblies/`，附 MESHES.md）。本卡产出**产包字段清单 + assemblies/components 口径 + 目录条目回填方案 + 街机 ROM/BIOS 红线（FR-E3）**；**纯准备卡，不产包、不改目录 jsonl、不建模、不下载任何 ROM/BIOS/二进制/贴图。**

## 一、产包字段清单（逐件口径）

| 件 | 字段 | 建议值 | 口径说明 |
|---|---|---|---|
| meta | id | `sega-system16` | 建议命名，待与 02 线目录规范对齐 |
| meta | era | 1985 | 目录 G-AC-000080 实扫 era=1985，整数无需化 |
| meta | manufacturer | Sega | 世嘉（基板厂商，非游戏名） |
| meta | category | `game-console` | **对齐 neo-geo-mvs**（MVS 基准已产包，category=game-console），街机基板线走 game-console 而非 arcade |
| runtime | emulator | `mame` | MAME `sys16` 驱动候选 [需核实]；FR-E3 红线，ROM 不入库 |
| runtime | media_hint | `cartridge` | schema 枚举含 `cartridge`，**枚举直取显式说明**（见下） |
| runtime | bios_required | false | System 16 多为基板 ROM（非独立 BIOS），保守 false [需核实] |
| runtime | output_sinks | 单视频 `external_crt` | surface 用 `external_crt`（schema 枚举为准），type=video、format=rgba8 |
| runtime | input_map | 投币 + 方向 + 按钮 | 街机摇杆八方向 + 按钮 + 投币 + 开始 |
| annotations | — | ≥30 条（role + flow + anim） | rom_board 插拔识别件、换卡不停机叙事、投币交互 |
| encyclopedia | — | ≥2500 汉字 | 底本=街机基板线建模任务卡 + 参数卡（1985 世嘉 16 位基板，孕育 MD 架构） |
| THIRD_PARTY | — | 三件套 + 街机 ROM/BIOS 红线（FR-E3） | 无模拟器/ROM 只清单级引用 |

> 字段清单对齐 `neo-geo-mvs`（05 线街机基板母本）；System 16 与 MVS 同属街机基板线，区别在于 **System 16 年代更早（1985 vs 1990）、单 ROM 板换卡、category=game-console（对齐 MVS）、media_hint=cartridge（枚举直取）**。

### media_hint 口径说明（cartridge 枚举直取）

- System 16 以 ROM 板（子板）更换游戏，属**可插拔介质**，对齐「换卡不停机」叙事。
- schema `media_hint` 枚举为 `none/cartridge/disk/firmware/tape/cd_rom/floppy`，其中 **`cartridge` 为直取枚举值**，直接取 `cartridge`、无需降级（对齐 GBC/NGPC 卡带直取口径）。
- 街机 ROM 受版权保护、不入库不下载，本卡仅清单级引用（FR-E3），media_hint 只提示介质特征、不含任何 ROM 文件。

### output_sinks 口径说明（单视频 external_crt）

- 街机基板视频输出接框体 CRT 屏，`output_sinks` **单视频**：`{"id": "crt_external", "surface": "external_crt", "type": "video", "format": "rgba8"}`。
- `surface` 取 schema 枚举 `external_crt`（对齐 neo-geo-mvs `crt_external` sink；区别于掌机 `handheld_lcd`、家用框体 `crt_display`）。
- 音频可后续追加 `speaker`（pcm16），本卡按任务书口径只落**单视频**。

## 二、assemblies（5 件沿用 310 产物）

TASK-310-Q 已产出 5 件低模 gltf，**本卡沿用、不重复建模**，产包时直接挂 `mesh_ref`：

| assembly | 名称 | mesh_ref | 节点名 = node_id | 说明 |
|---|---|---|---|---|
| mainboard | 主板 PCB | assemblies/mainboard.gltf | mainboard | 绿色 FR-4 基板，承载各芯片（104 顶点/156 三角） |
| cpu | 主 CPU | assemblies/cpu.gltf | cpu | 68000 处理器，DIP 封装（104/156） |
| graphics_chip | 图形芯片 | assemblies/graphics_chip.gltf | graphics_chip | 图形处理芯片（104/156） |
| sound_module | 音源模块 | assemblies/sound_module.gltf | sound_module | 音源处理模块（104/156） |
| rom_board | ROM 板 | assemblies/rom_board.gltf | rom_board | ROM 插槽板，供插拔识别件（104/156） |

> 5 件均为程序化盒子低模、多材质 baseColorFactor 纯色无贴图（对齐 MESHES.md 口径：绿 PCB 0.08,0.25,0.12 / 芯片黑 0.05,0.05,0.05 / 金属银 0.72,0.74,0.78 等）；顶点均 >100 且 <4000。
> **识别件**：`rom_board` ROM 板插拔识别件，是街机「换卡不停机」叙事的物理锚点（对齐展签资材 1「换卡不停机」）。

## 三、components（建议 3 件，挂 mainboard）

| component | 名称 | 挂载 | 说明 |
|---|---|---|---|
| m68000_cpu | Motorola 68000 处理器 | mainboard | 主 CPU，part_no=MC68000，主频约 10MHz [需核实] |
| graphics_ic | 图形芯片 | mainboard | System 16 定制图形处理 IC（型号需核实）[需核实] |
| sound_ic | 音源芯片 | mainboard | Yamaha YM2151 FM 音源（型号需核实）[需核实] |

> **命名理由（R-023 全局唯一）**：assemblies 装配体已占用 `cpu / graphics_chip / sound_module` 作为 mesh 件 id，故 components 取 `m68000_cpu / graphics_ic / sound_ic`，**与装配体 id 不重复**、满足 R-023 全局唯一契约（对齐 neo-geo-mvs components `cpu_68k/cpu_z80/ym2610` 不与装配体撞名先例）。三件均挂 `mainboard`（基板承载芯片）。

## 四、目录方案（G-AC-000080 回填，不落地）

- **设备包 id**：`sega-system16`（建议命名，待 02 线目录规范对齐）。
- **目录条目**：游戏机目录 `游戏机与手持大类_目录_v2.jsonl` 中**既有条目 `G-AC-000080「Sega System 16」`**，实扫字段：`{"id":"G-AC-000080","name":"Sega System 16","origin":"日本","status":"planned","device_id":null,"manufacturer":"Sega","era":1985,"taxonomy_path":["游戏机","街机","主板"],"influence":"世嘉 16 位基板，孕育了 MD 架构。"}`。
- 产包时回填该条目 `status`→`done`、`device_id`→`sega-system16`，**无需新建条目**；本卡**不落地目录 jsonl**，仅作回填方案预告。

## 五、红线（FR-E3 + 需核实 + 自检）

### 街机 ROM/BIOS 红线（FR-E3）

- System 16 基板 ROM/BIOS 受版权保护，**不入库、不下载**，产包仅做清单级引用（对齐 `emu-eco/03_街机ROM_BIOS清单级引用.md` 红线 FR-E3）。
- 真跑模拟器（MAME `sys16` 驱动候选 [需核实]）时 ROM 由**用户自备**，获取与授权单独走合规流程。
- 不随附任何模拟器二进制、ROM 文件、贴图；低模仅纯几何 + baseColorFactor 纯色。

### 「需核实」清单

| 项 | 内容 | 状态 |
|---|---|---|
| 处理器 | Motorola 68000 @ 10MHz | [需核实]（沿用 arcade-10 参数卡） |
| 分辨率 | 320×224 | [需核实] |
| 音源 | Yamaha YM2151 | [需核实] |
| 图形芯片 | System 16 定制图形 IC 型号 | [需核实] |
| 模拟器候选 | MAME `sys16` 驱动 | [需核实] |
| 介质 | ROM 板换卡 | [需核实]（media_hint=cartridge 直取） |

### 红线自检

本卡纯准备，不新增/修改任何 gltf、meta.json、runtime.json、annotations、目录 jsonl；未下载 ROM/BIOS/二进制/贴图；参数无来源一律标「需核实」；G-AC-000080 已实扫登记（status=planned、device_id=null）；只写本 md 文件一个交付物。
