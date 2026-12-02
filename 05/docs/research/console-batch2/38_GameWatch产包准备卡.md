# 38 · Game & Watch 产包准备卡（低模预研已齐，产包备料）

> 任务 TASK-340（05 线）· 完成日期：2026-12-02。
> 性质：**纯准备卡**——37 号预研卡已完成 Game & Watch 低模样板预研（6 件拆分方案）。本卡产出**产包字段清单 + 目录条目方案 + 接口红线（G&W 内置固化 ROM 红线）+ 需核实清单**；**纯准备卡，不产包、不改目录 jsonl、不建模。**

---

## 一、产包字段清单（逐件口径）

| 件 | 字段 | 建议值 | 口径说明 |
|---|---|---|---|
| meta | id | `game-and-watch` | 任务书口径 id=game-and-watch（建议命名，待与 02 线目录规范对齐） |
| meta | era | 1980 | 37 号预研卡 + 目录实扫 era=1980，整数无需化 |
| meta | category | `handheld` | 任务书口径（掌机 handheld）；落定须与 02 线 schema 对齐 [需核实] |
| meta | manufacturer | Nintendo | Nintendo（G&W 系列首款，横井军平枯萎技术思考起点） |
| runtime | emulator | `none`（保守） | G&W 内置固化 ROM 红线，无固件时保守 none（静态 + 翻盖开合 + 按键按压动画） |
| runtime | media_hint | `none` | G&W 无卡带/光盘、内置固化游戏；**schema media_hint 枚举无「内置固化」值，取 none（降级处理，显式说明）** |
| runtime | bios_required | false（保守 none） | 取决于 emulator 取值 |
| runtime | output_sinks | internal_lcd | 掌机内置段码液晶屏，单 surface（非外接 crt_display）；surface=internal_lcd 为任务书口径，落定须与 02 线 schema 对齐 [需核实] |
| runtime | input_map | 3 动作（keyboard，键名 `^KEY_[A-Z0-9_]+$`） | 左右方向（左/右）+ 动作键 |
| annotations | — | ≥30 条（16 role + 12 flow + 2 anim） | 翻盖开合 anim、按键按压 anim、翻盖外壳识别件、段码屏识别件 |
| encyclopedia | — | ≥2500 汉字 | 底本=37 号预研卡（G&W 系列首款，枯萎技术思考起点） |
| THIRD_PARTY | — | 三件套 + 内置固化 ROM 红线声明 | 无模拟器/ROM 只清单级引用 |

> 字段清单对齐 `wonderswan`（掌机完整产包体例）；Game & Watch 与 WonderSwan 同属掌机线，区别在于**翻盖外壳（clamshell）、段码液晶屏（非点阵）、6 件拆分、内置固化 ROM（无卡带）** 与 **media_hint=none（降级）+ output_sinks=internal_lcd（单 surface）**。

### assemblies 拆分建议（6 件）

| # | assembly（node_id） | 名称 | 说明 |
|---|---|---|---|
| 1 | case_front | 前壳 | 翻盖外壳正面（clamshell），含屏幕窗/左右按键位 |
| 2 | case_back | 后壳 | 翻盖外壳背面，含铭牌凹位/铰链轴 |
| 3 | lcd_panel | 段码屏 | 单色段式液晶屏（LCD），预制固定图形（非点阵） |
| 4 | buttons | 按键 | 左右动作软胶按键，供按压识别 |
| 5 | pcb | 主板 | 内置固化 ROM 的 PCB，元件贴图优先 |
| 6 | battery_compartment | 电池仓 | 机身背部纽扣电池仓（LR44 等） |

> assemblies 对齐任务书「case_front / case_back / lcd_panel / buttons / pcb / battery_compartment」6 件（生成器 PARTS 已定），与 37 号预研卡拆分一致；node_id 为**建议命名**（＝node_id），落定须与 02 线目录/建模规范对齐（本卡不登记目录 id）。

### components 拆分建议（3 件挂 case）

| component | 名称 | 挂载 | 说明 |
|---|---|---|---|
| mcu | 主控芯片 | case_front | 内置固化 ROM 的段码掌机主控（G&W 单芯片方案）[需核实] |
| lcd_driver | 段码屏驱动 | case_front | 段式液晶屏驱动 IC [需核实] |
| button_contacts | 按键导电垫 | case_front | 左右按键软胶导电垫 [需核实] |

> components 覆盖**按键/屏**相关件并挂 case（对齐掌机不单列 mainboard 口径）；component 命名 mcu/lcd_driver/button_contacts 均为**建议命名**，且**避免与 assemblies 键名（buttons/lcd_panel）重名**（参考 wonderswan 产包 components 做法）。

### media_hint 口径说明（无介质 → none 降级）

- Game & Watch 使用**内置固化游戏**，无卡带/光盘，schema `media_hint` 枚举**无「内置固化」值**，产包时**取 `none`（降级处理，显式说明：无介质）**，并在 THIRD_PARTY 显式标注。

## 二、目录方案（G-HH-000001 条目回填）

- **设备包 id**：`game-and-watch`（任务书口径，建议命名，待 02 线目录规范对齐）。
- **目录条目**：游戏机目录中**既有条目 `G-HH-000001「Game & Watch Ball」`**（Nintendo、1980、planned，taxonomy_path＝游戏机/掌机/其他掌机，influence＝「G&W 系列首款，横井军平枯萎技术思考的起点」，目录实扫已确认）。产包时回填 status→done、device_id→game-and-watch，**无需新建条目**；本卡**不落地、不登记目录 id、不擅入定案**。
- **系列其余型号**：`G-HH-000002~000006` 等系列型号声明**清单级、不逐一产包**（本卡仅对应 `G-HH-000001` Ball 单机）。

## 三、接口红线（G&W 内置固化 ROM 红线）

- G&W 内置固化 ROM 受版权保护，**不入库、不下载、不随附**，产包仅做清单级引用。
- 真跑模拟器（MAME `gnw_ball` 驱动候选）时固化 ROM 由**用户自备**，获取与授权单独走合规流程。
- 若无法合规获取固件，`runtime.emulator` 保守取 `none`（静态 + 翻盖开合 + 按键按压动画演示）。
- 接口层不落地任何二进制：不下载 ROM/BIOS/二进制/贴图，仅以 `media_hint=none` 与 `emulator=none` 描述接口。

## 四、「需核实」清单

| 项 | 内容 | 状态 |
|---|---|---|
| 尺寸 | G&W Ball 约 98×60 mm；段码屏约 45×30 mm | [需核实]（沿用 37 号预研卡） |
| 配色 | 银灰壳 0.72,0.73,0.75 / 屏幕反射灰 0.30,0.32,0.34 / PCB 绿 0.10,0.40,0.20 等 | [需核实] |
| 主控 | 内置固化 ROM 单芯片主控（G&W 单芯片方案） | [需核实]（沿用公开资料） |
| 模拟器候选许可 | MAME gnw_ball 驱动 | [需核实] |
| 介质 | 内置固化游戏（无卡带/光盘） | [需核实]（media_hint 取 none，无介质降级） |

## 五、红线自检

本卡纯准备，不新增/修改任何 gltf、meta.json、annotations、目录 jsonl；未下载 ROM/BIOS/二进制/贴图；参数无来源一律标「需核实」；G&W 内置固化 ROM 红线只清单级引用；本卡**仅新增 38_GameWatch产包准备卡.md 一个文件**（TASK-340）。
