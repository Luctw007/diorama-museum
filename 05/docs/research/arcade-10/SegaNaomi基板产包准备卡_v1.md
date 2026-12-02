# Sega Naomi 基板产包准备卡 v1

> 任务 TASK-335（05 线）· 完成日期：2026-11-30。
> 性质：**纯准备卡**——为 `content/sega-naomi`（待建）出 Sega Naomi 街机基板产包准备卡（对应目录 `G-AC-000087「Sega Naomi」`）；本卡产出**产包字段清单 + assemblies/components 口径 + 目录条目回填方案 + 街机 ROM/BIOS 红线（FR-E3）**；**纯准备卡，不产包、不改目录 jsonl、不建模、不下载任何 ROM/BIOS/二进制/贴图。**

## 一、产包字段清单（逐件口径）

| 件 | 字段 | 建议值 | 口径说明 |
|---|---|---|---|
| meta | id | `sega-naomi` | 建议命名，待与 02 线目录规范对齐 |
| meta | era | 1998 | 目录 G-AC-000087 实扫 era=1998，整数无需化 |
| meta | manufacturer | Sega | 世嘉（基板厂商，非游戏名） |
| meta | category | `game-console` | **对齐 sega-system16**（街机基板线走 game-console 而非 arcade） |
| runtime | emulator | `mame` | MAME `naomi` 驱动候选 [需核实]；备选 Demul [需核实]；FR-E3 红线，ROM 不入库 |
| runtime | media_hint | `cd_rom` | GD-ROM 无枚举，取 `cd_rom` 代指（对齐 Dreamcast 先例，显式标注降级代指、不另造枚举值，见下） |
| runtime | bios_required | false | Naomi BIOS 为 ROM，随基板由用户自备，非独立内置 [需核实] |
| runtime | output_sinks | 单视频 `external_crt` | surface 用 `external_crt`（schema 枚举为准），type=video、format=rgba8 |
| runtime | input_map | 投币 + 方向 + 按钮 | 街机摇杆方向 + 按钮 + 投币 + 开始 |
| annotations | — | ≥30 条（role + flow + anim） | super_cap 超级电容识别件、gdrom_drive 换碟识别件、投币交互 |
| encyclopedia | — | ≥2500 汉字 | 底本=街机基板线建模任务卡 + 参数卡（1998 世嘉 Dreamcast 同源基板） |
| THIRD_PARTY | — | 三件套 + 街机 ROM/BIOS 红线（FR-E3） | 无模拟器/ROM 只清单级引用 |

> 字段清单对齐 `sega-system16`（05 线街机基板母本）；Naomi 与 System 16 同属街机基板线，区别在于 **Naomi 年代更晚（1998 vs 1985）、GD-ROM 换游戏（media_hint=cd_rom 代指）、新增 super_cap 超级电容与 gdrom_drive 件、SH-4 CPU**。

### media_hint 口径说明（GD-ROM → cd_rom 降级代指）

- Naomi 使用 GD-ROM 专用光盘介质换游戏，schema `media_hint` 枚举为 `none/cartridge/disk/firmware/tape/cd_rom/floppy`，**无 gd_rom**。
- 因此产包时 `media_hint` 取最接近的 **`cd_rom`**（光盘只读），**显式标注为「降级代指」**，不另造枚举值（对齐 Dreamcast 产包准备卡 GD-ROM→cd_rom 先例）。
- 街机 ROM/BIOS 受版权保护、不入库不下载，本卡仅清单级引用（FR-E3），media_hint 只提示介质特征、不含任何 ROM 文件。

### output_sinks 口径说明（单视频 external_crt）

- 街机基板视频输出接框体 CRT 屏，`output_sinks` **单视频**：`{"id": "crt_external", "surface": "external_crt", "type": "video", "format": "rgba8"}`。
- `surface` 取 schema 枚举 `external_crt`（对齐 sega-system16 `crt_external` sink；区别于掌机 `handheld_lcd`、家用框体 `crt_display`）。
- 音频可后续追加 `speaker`（pcm16），本卡按任务书口径只落**单视频**。

## 二、assemblies（7 件沿用低模生成器 PARTS 产物）

低模生成器 PARTS 已定 7 件低模 gltf，**本卡沿用、不重复建模**，产包时直接挂 `mesh_ref`：

| assembly | 名称 | mesh_ref | 节点名 = node_id | 说明 |
|---|---|---|---|---|
| mainboard | 主板 PCB | assemblies/mainboard.gltf | mainboard | 绿色 FR-4 基板，承载各芯片（136 顶点） |
| cpu | 主 CPU | assemblies/cpu.gltf | cpu | **SH-4 处理器（识别件）**，BGA 封装（112 顶点） |
| graphics_chip | 图形芯片 | assemblies/graphics_chip.gltf | graphics_chip | 图形处理芯片（120 顶点） |
| sound_module | 音源模块 | assemblies/sound_module.gltf | sound_module | 音源处理模块（104 顶点） |
| rom_board | ROM 板 | assemblies/rom_board.gltf | rom_board | ROM 承载板（120 顶点） |
| super_cap | 超级电容 | assemblies/super_cap.gltf | super_cap | **超级电容（新增件，Naomi 相对 System 16 差异）**（112 顶点） |
| gdrom_drive | GD-ROM 光驱 | assemblies/gdrom_drive.gltf | gdrom_drive | **GD-ROM 光驱（新增件，换游戏叙事锚点）**（120 顶点） |

> 7 件均为程序化盒子低模、多材质 baseColorFactor 纯色无贴图（对齐 MESHES.md 口径）；顶点均 >100 且 <4000。
> **识别件**：`cpu` 的 SH-4 CPU 识别件（Dreamcast 同源主 CPU）；`super_cap` 超级电容识别件；`gdrom_drive` GD-ROM 光驱换碟识别件，是「换碟不停机」叙事的物理锚点。
> 与 System 16 差异化：新增 **super_cap（超级电容）** 与 **gdrom_drive（GD-ROM 光驱）** 两件；sound_module 沿用 System 16 命名（非 QSound 子板）。

## 三、components（建议 3 件，挂 mainboard）

| component | 名称 | 挂载 | 说明 |
|---|---|---|---|
| sh4_cpu | Hitachi SH-4 处理器 | mainboard | 主 CPU，part_no=SH-4，主频约 200MHz [需核实] |
| graphics_ic | 图形芯片 | mainboard | Naomi 定制图形处理 IC（型号需核实）[需核实] |
| sound_ic | 音源芯片 | mainboard | Naomi 音源芯片（型号需核实）[需核实] |

> **命名理由（R-023 全局唯一）**：assemblies 装配体已占用 `cpu / graphics_chip / sound_module` 作为 mesh 件 id，故 components 取 `sh4_cpu / graphics_ic / sound_ic`，**与装配体 id 不重复**、满足 R-023 全局唯一契约（对齐 sega-system16 components 不与装配体撞名先例）。三件均挂 `mainboard`（基板承载芯片）。

## 四、目录方案（G-AC-000087 回填，不落地）

- **设备包 id**：`sega-naomi`（建议命名，待 02 线目录规范对齐）。
- **目录条目**：游戏机目录 `游戏机与手持大类_目录_v2.jsonl` 中**既有条目 `G-AC-000087「Sega Naomi」`**，实扫字段：origin=日本、era=1998、status=planned、device_id=null、manufacturer=Sega、taxonomy_path=[游戏机, 街机, 主板]、influence=「Dreamcast 同源基板，街机与家用互通」。
- 产包时回填该条目 `status`→`done`、`device_id`→`sega-naomi`，**无需新建条目**；本卡**不落地目录 jsonl**，仅作回填方案预告。

## 五、红线（FR-E3 + 需核实 + 自检）

### 街机 ROM/BIOS 红线（FR-E3）

- Naomi 基板 ROM/BIOS 与 GD-ROM 游戏数据受版权保护，**不入库、不下载**，产包仅做清单级引用（对齐 `emu-eco/03_街机ROM_BIOS清单级引用.md` 红线 FR-E3）。
- 真跑模拟器（MAME `naomi` 驱动候选 [需核实] / Demul [需核实]）时 ROM/BIOS 由**用户自备**，获取与授权单独走合规流程。
- 不随附任何模拟器二进制、ROM 文件、贴图；低模仅纯几何 + baseColorFactor 纯色。

### 「需核实」清单

| 项 | 内容 | 状态 |
|---|---|---|
| 处理器 | Hitachi SH-4 @ 200MHz | [需核实]（沿用 arcade-10 参数卡） |
| 分辨率 | 640×480 | [需核实] |
| 图形芯片 | Naomi 定制图形 IC 型号 | [需核实] |
| 音源芯片 | Naomi 音源芯片型号 | [需核实] |
| 模拟器候选 | MAME `naomi` / Demul 驱动 | [需核实] |
| 介质 | GD-ROM（media_hint=cd_rom 降级代指） | [需核实] |

### 红线自检

本卡纯准备，不新增/修改任何 gltf、meta.json、runtime.json、annotations、目录 jsonl；未下载 ROM/BIOS/二进制/贴图；参数无来源一律标「需核实」；G-AC-000087 已实扫登记（status=planned、device_id=null）；只写本 md 文件一个交付物。
