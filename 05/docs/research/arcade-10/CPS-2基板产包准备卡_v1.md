# CPS-2 基板产包准备卡 v1

> 任务 TASK-335（05 线）· 完成日期：2026-11-30。
> 性质：**纯准备卡**——为 `content/cps2`（待建）出 CPS-2 基板产包准备卡（对应目录 `G-AC-000078「Capcom CPS-2」`）；**纯准备卡，不产包、不改目录 jsonl、不重复建模、不下载任何东西**。
> 口径：体例母本 = `content/cps1` 产包体例（CPS-1 基板产包准备卡）；assemblies 沿用低模 5 件 gltf（低模生成器 PARTS 已定），不做重建。

## 一、产包字段清单（meta / runtime）

> 字段清单对齐 `cps1` 产包体例；CPS-2 与 CPS-1 同为卡带换卡基板线，`category` 与 `media_hint` 口径一致。

| 归属 | 字段 | 建议值 | 口径说明 |
|---|---|---|---|
| meta | id | `cps2` | 设备包 id（对齐目录 G-AC-000078 的 device_id 回填目标） |
| meta | name.zh / name.en | Capcom CPS-2 / CP System II | 别名「CP System II」建议在目录 aliases 登记 |
| meta | era | 1993 | CPS-2 首发年代，整数（目录实扫 era=1993） |
| meta | manufacturer | Capcom | 卡普空 |
| meta | category | `game-console` | **对齐 cps1**（基板线产包体例），不取 `arcade` |
| runtime | media_hint | `cartridge` | **枚举直取显式说明**：`media_hint` 属 runtime 字段（非 meta）；CPS-2 为 ROM 板/卡带换卡基板，枚举直取 `cartridge`，与 cps1 同值 |
| runtime | emulator / version / system | mame / 0.289 / `cps2` | MAME `cps2` 驱动候选 [需核实]；version 对齐 cps1 0.289，实际以构建时 MAME 为准 |
| runtime | bios_required | false | CPS-2 无独立 BIOS，QSound 固件（qsound.zip）随游戏 ROM 承载 [需核实] |
| runtime | output_sinks | 单视频 sink | surface=`external_crt`（schema 枚举），详见下 |
| runtime | input_map | 投币 + 方向 + 按钮 | 摇杆四方向 + 按钮 + 投币/开始，详见下 |

### output_sinks（单视频）口径

- CPS-2 产包 `output_sinks` 只配**单视频** sink：`type=video`、`format=rgba8`、`surface=external_crt`。
- **surface 用 `external_crt`（schema 枚举直取）**：建模任务卡曾写 `crt_external`，按 schema 以 `external_crt` 为准——`crt_external` 实为 output_sink 的 **id**，`external_crt` 才是 **surface** 枚举值（对齐 cps1：id=`crt_external`、surface=`external_crt`）。

### input_map 口径（投币 + 方向 + 按钮）

| 动作 | 建议键位 | 说明 |
|---|---|---|
| 方向 | joystick hat（up/down/left/right） | 摇杆四方向，对齐 cps1 键位口径 |
| 按钮 | 6 键（btn0–btn5） | CPS-2 街霸 Alpha/恶魔战士六键布局 [需核实]，对齐 cps1 六键口径 |
| 开始 | p1_start（keyboard） | 对齐 cps1 KEY_ENTER 口径 |
| 投币 | p1_coin（keyboard） | 对齐 cps1 KEY_C 口径 |

## 二、assemblies 沿用方案（5 件，不重复建模）

> 沿用低模生成器 PARTS 已定的 5 件 gltf（节点名 = node_id），产包**直接引用 mesh_ref，不重复建模、不重建几何**。

| mesh_ref | node_id | 内容 | 来源 |
|---|---|---|---|
| assemblies/mainboard.gltf | mainboard | 主板 PCB（绿色 FR-4 + 芯片 + 电容 + 接口 + 散热片） | 低模生成器 PARTS 沿用 |
| assemblies/cpu.gltf | cpu | 主 CPU（68000 处理器 DIP 封装） | 低模生成器 PARTS 沿用 |
| assemblies/graphics_chip.gltf | graphics_chip | 图形芯片 | 低模生成器 PARTS 沿用 |
| assemblies/qsound_board.gltf | qsound_board | QSound 音源子板（**识别件**，CPS-2 相对 CPS-1 的核心差异件） | 低模生成器 PARTS 沿用 |
| assemblies/rom_board.gltf | rom_board | ROM 插槽板（插拔识别件，换卡不停机叙事锚点） | 低模生成器 PARTS 沿用 |

- 各件顶点数：mainboard 128 / cpu 104 / graphics_chip 120 / qsound_board 120 / rom_board 112，均 >100 且 <4000，符合低模口径（对齐 `MESHES.md`）。
- **qsound_board 替换 sound_module**：与 CPS-1 差异化，CPS-2 以 QSound 音源子板（承载 QSound DSP 固件）替换 CPS-1 的音源模块，是 CPS-2 识别件。
- **rom_board 插拔识别件**：ROM 板可插拔，是街机「换卡不停机」叙事的物理锚点（对齐展签资材 1）。

## 三、components 拆分建议（R-023 全局唯一）

> 装配体 id 已含 `cpu` / `graphics_chip` / `qsound_board`，按 R-023 全局唯一约束，组件 id **不得重复**，故组件改名挂载到 `mainboard`：

| component id | 名称 | type | 挂载 assembly | 说明 |
|---|---|---|---|---|
| m68000_cpu | Motorola 68000 处理器 | ic | mainboard | 因装配体已含 `cpu`，组件改名 `m68000_cpu` 避免 id 冲突 |
| graphics_ic | 图形芯片 | ic | mainboard | 因装配体已含 `graphics_chip`，组件改名 `graphics_ic` |
| sound_ic | QSound 音源芯片 | ic | mainboard | 因装配体已含 `qsound_board`，组件改名 `sound_ic`（QSound DSP 芯片） |

- `rom_board` 无对应 component：ROM 内容受 FR-E3 红线约束，仅清单级引用，不建 ROM/BIOS 组件。
- part_no 建议：`MC68000`（CPU）[需核实]，图形芯片型号待 MAME 源码复核 [需核实]；QSound DSP 芯片型号待复核 [需核实]。

## 四、目录方案（G-AC-000078 回填，不落地）

- **设备包 id**：`cps2`。
- **目录条目**：游戏机目录 `catalog/游戏机与手持大类_目录_v2.jsonl` 中**既有条目 `G-AC-000078「Capcom CPS-2」`**（实扫 2026-11-30：origin=日本、era=1993、status=planned、device_id=null、taxonomy_path=[游戏机, 街机, 主板]、influence=「CPS-1 后继，街霸 Alpha 与恶魔战士平台」）。
- **回填方案**（本卡**不落地**，产包轮次执行）：将 `G-AC-000078` 的 `status` planned→done、`device_id`→`cps2`，`sources` 补产包来源；**无需新建条目**。
- 同批基板线邻居条目（CPS-1 / CPS-3 / System 16 等，G-AC-000077–000080）保持各自 planned，不在本卡范围内。

## 五、街机 ROM/BIOS 红线（FR-E3）

- 街机基板 ROM/BIOS 受版权保护，**不入库、不下载**，产包仅清单级引用（对齐 `emu-eco/03_街机ROM_BIOS清单级引用.md` 红线 FR-E3）。
- 真跑模拟器（MAME `cps2` 驱动候选 [需核实]）时 ROM 由**用户自备**，获取与授权单独走合规流程；QSound 固件（`qsound.zip`）随 ROM 由用户自备，不下发。
- 本卡只做低模网格（纯几何、无 ROM 内容），不随附任何模拟器二进制、ROM/BIOS 文件、贴图。
- 敏感值（处理器型号/主频 68000 @ 16MHz + QSound、分辨率 384×224、模拟器驱动 `cps2` 等）沿用 `arcade-10/街机10台_参数卡_v1.md`，一律标 [需核实]，正式产包前按 MAME 源码/基板文档复核。

> 红线自检：本卡纯准备，不新增/修改任何 gltf、meta.json、annotations、目录 jsonl；未下载 ROM/BIOS/二进制/贴图；参数无来源一律标「需核实」；只写本 1 个 md 文件。
