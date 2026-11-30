# 35 · WonderSwan 产包准备卡（低模预研已齐，产包备料）

> 任务 TASK-330-N（05 线）· 完成日期：2026-11-28。
> 性质：**纯准备卡**——34 号预研卡已完成 WonderSwan 低模样板预研（6 件拆分方案）。本卡产出**产包字段清单 + 目录条目方案 + 接口红线（WS BIOS/ROM 红线）+ 需核实清单**；**纯准备卡，不产包、不改目录 jsonl、不建模。**

---

## 一、产包字段清单（逐件口径）

| 件 | 字段 | 建议值 | 口径说明 |
|---|---|---|---|
| meta | id | `wonderswan` | 任务书口径 id=wonderswan（建议命名，待与 02 线目录规范对齐） |
| meta | era | 1999 | 34 号预研卡 + 目录实扫 era=1999，整数无需化 |
| meta | category | `handheld` | 任务书口径（掌机 handheld）；既有掌机产包卡多取 game-console，本卡按任务书显式指定 handheld，落定须与 02 线 schema 对齐 [需核实] |
| meta | manufacturer | Bandai | Bandai（横井军平晚年设计的掌机，非品类代表） |
| runtime | emulator | `none`（保守） | WS BIOS/ROM 红线，无固件时保守 none（静态 + 屏幕旋转 + 卡带插拔动画） |
| runtime | media_hint | `cartridge` | WS 卡带；**schema media_hint 枚举有 cartridge，直接取用（显式说明，无需降级）** |
| runtime | bios_required | false（保守 none） | 取决于 emulator 取值 |
| runtime | output_sinks | handheld_lcd+speaker | 掌机用 handheld_lcd（黑白液晶屏），非 crt_display；**横竖双持屏单 surface**（单块 LCD 支持横竖两种握持方向，仍为单一 surface，不拆双屏） |
| runtime | input_map | 8 动作（keyboard，键名 `^KEY_[A-Z0-9_]+$`） | 十字键四向（上/下/左/右）+ A + B + 开始 + 电源（横竖双持共用单套方向键十字） |
| annotations | — | ≥30 条（16 role + 12 flow + 2 anim） | 屏幕横竖旋转 anim、卡带插拔 anim、按键按压 anim、横竖双持识别件、黑白液晶屏识别件 |
| encyclopedia | — | ≥2500 汉字 | 底本=34 号预研卡（横井军平晚年设计，横竖双持，廉价长续航） |
| THIRD_PARTY | — | 三件套 + BIOS/ROM 红线声明 | 无模拟器/BIOS 只清单级引用 |

> 字段清单对齐 `game-boy`（掌机完整产包体例）；WonderSwan 与 Game Boy 同属竖版掌机线，区别在于 **横竖双持（屏幕旋转 + 横竖两套键位布局）、6 件拆分、黑白液晶屏、单节 AA 电池仓** 与 **output_sinks=handheld_lcd+speaker（单 surface）**。

### assemblies 拆分建议（6 件）

| # | assembly（node_id） | 名称 | 说明 |
|---|---|---|---|
| 1 | chassis | 竖版机身 | 竖持主体机身，含屏幕区/横竖两套键位区/卡带口，整机主体 |
| 2 | screen_module | 屏幕模块 | 正面黑白液晶屏模块（关机态），支持横竖旋转 |
| 3 | d_pad | 十字键 | 横竖两套方向键（横屏 X 系/竖屏方向键），供按压识别 |
| 4 | buttons | 按键 | 横竖两套 A/B 键（竖持 A/B、横持 Y/X），供按压识别 |
| 5 | cartridge_slot | 卡带槽 | 顶部/背部 WS 卡带槽，供卡带插拔动画 |
| 6 | battery_compartment | 电池仓 | 机身背部电池仓（单节 AA） |

> assemblies 对齐任务书「chassis / screen_module / d_pad / buttons / cartridge_slot / battery_compartment」6 件，与 34 号预研卡拆分一致；node_id 为**建议命名**（＝node_id），落定须与 02 线目录/建模规范对齐（本卡不登记目录 id）。

### components 拆分建议（3 件挂 chassis）

| component | 名称 | 挂载 | 说明 |
|---|---|---|---|
| cpu | 主处理器 | chassis | NEC V30 MZ（16 位，类 8086 变体）[需核实] |
| ram | 主内存芯片 | chassis | WS 主内存（约 16KB 系统 RAM + 视频 RAM）[需核实] |
| sound_ic | 音源芯片 | chassis | WS 音效处理 [需核实] |

> **任务书口径 3 件**（cpu / ram / sound_ic 挂 chassis），区别于 GBC/NGPC 的 4 件（不含 gpu/ppu），本卡按任务书取 3 件并注明；**掌机无 mainboard 先例**：components 均挂 chassis（对齐掌机不单列 mainboard 口径）；component 命名 cpu/ram/sound_ic 均为**建议命名**。

### media_hint 口径说明（WS 卡带 → cartridge）

- WonderSwan 使用 **WS 卡带** 介质，schema `media_hint` 枚举**有 `cartridge`**，产包时**直接取 `cartridge`（显式说明，无需降级）**，并在 THIRD_PARTY 显式标注（对齐 GB/GBA 卡带先例）。

## 二、目录方案（G-HH-000024 条目回填）

- **设备包 id**：`wonderswan`（任务书口径，建议命名，待 02 线目录规范对齐）。
- **目录条目**：游戏机目录中**既有条目 `G-HH-000024「WonderSwan」`**（Bandai、1999、planned，taxonomy_path＝游戏机/掌机/其他掌机，influence＝「横井军平晚年设计，廉价长续航，日本市场表现亮眼」，目录实扫已确认）。产包时回填 status→done、device_id→wonderswan，**无需新建条目**；本卡**不落地、不登记目录 id、不擅入定案**。

## 三、接口红线（WS BIOS/ROM 红线）

- WS 系统固件（BIOS）与游戏 ROM（卡带）受版权保护，**不入库、不下载**，产包仅做清单级引用。
- 真跑模拟器（Oswan / Mednafen）时固件/ROM 由**用户自备**，获取与授权单独走合规流程。
- 若无法合规获取固件，`runtime.emulator` 保守取 `none`（静态 + 屏幕旋转 + 卡带插拔动画演示）。
- 接口层不落地任何二进制：不下载 ROM/BIOS/二进制/贴图，仅以 `media_hint=cartridge` 与 `emulator=none` 描述接口。

## 四、「需核实」清单

| 项 | 内容 | 状态 |
|---|---|---|
| 尺寸 | WS 约 74×24×128 mm（竖持）；屏幕约 2.5 英寸黑白 LCD | [需核实]（沿用 34 号预研卡） |
| 配色 | 灰白机身 0.82,0.84,0.86 / 深灰面板 0.25,0.25,0.28 / 屏幕黑 0.02,0.02,0.03 等 | [需核实] |
| CPU | NEC V30 MZ（16 位，类 8086 变体） | [需核实]（沿用公开资料） |
| 模拟器候选许可 | Oswan / Mednafen | [需核实] |
| 介质 | WS 卡带 | [需核实]（media_hint 取 cartridge，有枚举） |

## 五、红线自检

本卡纯准备，不新增/修改任何 gltf、meta.json、annotations、目录 jsonl；未下载 ROM/BIOS/二进制/贴图；参数无来源一律标「需核实」；WS BIOS/ROM 红线只清单级引用；本卡**仅新增 35_WonderSwan产包准备卡.md 一个文件**（TASK-330-N）。
