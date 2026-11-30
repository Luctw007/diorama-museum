# CPS-1 基板产包准备卡 v1

> 任务 TASK-330-B（05 线）· 完成日期：2026-11-28。
> 性质：**纯准备卡**——为 `content/cps1` 出 CPS-1 基板产包准备卡（对应目录 `G-AC-000077「Capcom CPS-1」`）；**纯准备卡，不产包、不改目录 jsonl、不重复建模、不下载任何东西**。
> 口径：体例母本 = `content/neo-geo-mvs/meta.json`（基板线产包体例母本）；网格沿用 TASK-310-P 低模 5 件 gltf，不做重建。

## 一、产包字段清单（meta / runtime）

> 字段清单对齐 `neo-geo-mvs` 产包体例；CPS-1 与 Neo Geo MVS 同为卡带换卡基板线，`category` 与 `media_hint` 口径一致。

| 归属 | 字段 | 建议值 | 口径说明 |
|---|---|---|---|
| meta | id | `cps1` | 设备包 id（对齐目录 G-AC-000077 的 device_id 回填目标） |
| meta | name.zh / name.en | Capcom CPS-1 / CP System | 别名「CP System」已在目录 aliases 登记 |
| meta | era | 1988 | CPS-1 首发年代，整数 |
| meta | manufacturer | Capcom | 卡普空 |
| meta | category | `game-console` | **对齐 neo-geo-mvs**（基板线体例母本），不取 `arcade` |
| runtime | media_hint | `cartridge` | **枚举直取显式说明**：`media_hint` 属 runtime 字段（非 meta）；CPS-1 为 ROM 板/卡带换卡基板，枚举直取 `cartridge`，与 neo-geo-mvs 同值，无需落 `none` |
| runtime | emulator / version / system | mame / 0.289 / `cps1` | MAME `cps1` 驱动候选 [需核实]；version 对齐 neo-geo-mvs 0.289，实际以构建时 MAME 为准 |
| runtime | bios_required | false | CPS-1 无独立 BIOS，游戏程序由 ROM 板承载 [需核实] |
| runtime | output_sinks | 单视频 sink | surface=`external_crt`（schema 枚举），详见下 |
| runtime | input_map | 投币 + 方向 + 按钮 | 摇杆四方向 + 按钮 + 投币/开始，详见下 |

### output_sinks（单视频）口径

- CPS-1 产包 `output_sinks` 只配**单视频** sink：`type=video`、`format=rgba8`、`surface=external_crt`。
- **surface 用 `external_crt`（schema 枚举直取）**：建模任务卡曾写 `crt_external`，按 schema 以 `external_crt` 为准——`crt_external` 实为 output_sink 的 **id**，`external_crt` 才是 **surface** 枚举值（对齐 neo-geo-mvs：id=`crt_external`、surface=`external_crt`）。

### input_map 口径（投币 + 方向 + 按钮）

| 动作 | 建议键位 | 说明 |
|---|---|---|
| 方向 | joystick hat（up/down/left/right） | 摇杆四方向，对齐 neo-geo-mvs 键位口径 |
| 按钮 | 6 键（btn0–btn5） | CPS-1 街霸 II 六键布局 [需核实]，对齐 neo-geo-mvs 四键基础上扩充 |
| 开始 | p1_start（keyboard） | 对齐 neo-geo-mvs KEY_ENTER 口径 |
| 投币 | p1_coin（keyboard） | 对齐 neo-geo-mvs KEY_F5 口径 |

## 二、assemblies 沿用方案（5 件，不重复建模）

> 沿用 TASK-310-P 产物：`content/cps1/assemblies/` 下已建 5 件 gltf（节点名 = node_id），产包**直接引用 mesh_ref，不重复建模、不重建几何**。

| mesh_ref | node_id | 内容 | 来源 |
|---|---|---|---|
| assemblies/mainboard.gltf | mainboard | 主板 PCB（绿色 FR-4 + 芯片×4 + 电容×3 + 接口×2 + 散热片×2） | TASK-310-P 沿用 |
| assemblies/cpu.gltf | cpu | 主 CPU（68000 处理器 DIP 封装） | TASK-310-P 沿用 |
| assemblies/graphics_chip.gltf | graphics_chip | 图形芯片 | TASK-310-P 沿用 |
| assemblies/sound_module.gltf | sound_module | 音源模块 | TASK-310-P 沿用 |
| assemblies/rom_board.gltf | rom_board | ROM 插槽板（**插拔识别件**，换卡不停机叙事锚点） | TASK-310-P 沿用 |

- 各件顶点数 104、三角 156，均 >100 且 <4000，符合低模口径（对齐 `MESHES.md`）。
- **rom_board 插拔识别件**：ROM 板可插拔，是街机「换卡不停机」叙事的物理锚点（对齐展签资材 1）。

## 三、components 拆分建议（R-023 全局唯一）

> 装配体 id 已含 `cpu` / `graphics_chip` / `sound_module`，按 R-023 全局唯一约束，组件 id **不得重复**，故组件改名挂载到 `mainboard`：

| component id | 名称 | type | 挂载 assembly | 说明 |
|---|---|---|---|---|
| m68000_cpu | Motorola 68000 处理器 | ic | mainboard | 因装配体已含 `cpu`，组件改名 `m68000_cpu` 避免 id 冲突 |
| graphics_ic | 图形芯片 | ic | mainboard | 因装配体已含 `graphics_chip`，组件改名 `graphics_ic` |
| sound_ic | 音源芯片 | ic | mainboard | 因装配体已含 `sound_module`，组件改名 `sound_ic` |

- `rom_board` 无对应 component：ROM 内容受 FR-E3 红线约束，仅清单级引用，不建 ROM/BIOS 组件。
- part_no 建议：`MC68000`（CPU）[需核实]，图形/音源芯片型号待 MAME 源码复核 [需核实]。

## 四、目录方案（G-AC-000077 回填，不落地）

- **设备包 id**：`cps1`。
- **目录条目**：游戏机目录 `catalog/游戏机与手持大类_目录_v2.jsonl` 中**既有条目 `G-AC-000077「Capcom CPS-1」`**（实扫 2026-11-28：status=planned、device_id=null、taxonomy_path=[游戏机, 街机, 主板]、aliases=[CP System]）。
- **回填方案**（本卡**不落地**，产包轮次执行）：将 `G-AC-000077` 的 `status` planned→done、`device_id`→`cps1`，`sources` 补产包来源；**无需新建条目**。
- 同批基板线邻居条目（CPS-2 / CPS-3 / System 16 等，G-AC-000078–000080）保持 planned，不在本卡范围内。

## 五、街机 ROM/BIOS 红线（FR-E3）

- 街机基板 ROM/BIOS 受版权保护，**不入库、不下载**，产包仅清单级引用（对齐 `emu-eco/03_街机ROM_BIOS清单级引用.md` 红线 FR-E3）。
- 真跑模拟器（MAME `cps1` 驱动候选 [需核实]）时 ROM 由**用户自备**，获取与授权单独走合规流程。
- 本卡只做低模网格（纯几何、无 ROM 内容），不随附任何模拟器二进制、ROM/BIOS 文件、贴图。
- 敏感值（处理器型号/主频 68000 @ 10MHz、分辨率 384×224、模拟器驱动 `cps1` 等）沿用 `arcade-10/街机10台_参数卡_v1.md`，一律标 [需核实]，正式产包前按 MAME 源码/基板文档复核。

> 红线自检：本卡纯准备，不新增/修改任何 gltf、meta.json、annotations、目录 jsonl；未下载 ROM/BIOS/二进制/贴图；参数无来源一律标「需核实」；只写本 1 个 md 文件。
