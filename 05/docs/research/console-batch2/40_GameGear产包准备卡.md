# 40 · Game Gear 产包准备卡（低模预研已齐，产包备料）

> 任务 TASK-340（05 线）· 完成日期：2026-12-02。
> 性质：**纯准备卡**——39 号预研卡已完成 Game Gear 低模样板预研（6 件拆分方案）。本卡产出**产包字段清单 + 目录条目方案 + 接口红线（GG 卡带 FR-E3 红线）+ 需核实清单**；**纯准备卡，不产包、不改目录 jsonl、不建模。**

---

## 一、产包字段清单（逐件口径）

| 件 | 字段 | 建议值 | 口径说明 |
|---|---|---|---|
| meta | id | `game-gear` | 任务书口径 id=game-gear（建议命名，待与 02 线目录规范对齐） |
| meta | era | 1990 | 39 号预研卡 + 目录实扫 era=1990，整数无需化 |
| meta | category | `handheld` | 任务书口径（掌机 handheld）；落定须与 02 线 schema 对齐 [需核实] |
| meta | manufacturer | Sega | Sega（世嘉彩色掌机，硬件强于 GB 但续航短板） |
| runtime | emulator | `none`（保守） | GG 卡带 FR-E3 红线，无固件时保守 none（静态 + 卡带插拔 + 按键按压动画） |
| runtime | media_hint | `cartridge` | GG 卡带；**schema media_hint 枚举有 cartridge，直接取用（显式说明，无需降级）** |
| runtime | bios_required | false（保守 none） | 取决于 emulator 取值 |
| runtime | output_sinks | internal_lcd | 掌机内置背光彩色液晶屏，单 surface（非外接 crt_display）；surface=internal_lcd 为任务书口径，落定须与 02 线 schema 对齐 [需核实] |
| runtime | input_map | 7 动作（keyboard，键名 `^KEY_[A-Z0-9_]+$`） | 十字键四向（上/下/左/右）+ 双动作键（1/2）+ Start |
| annotations | — | ≥30 条（16 role + 12 flow + 2 anim） | 卡带插拔 anim、按键按压 anim、彩色液晶屏识别件、十字键识别件 |
| encyclopedia | — | ≥2500 汉字 | 底本=39 号预研卡（世嘉彩色掌机，硬件强于 GB 但续航短板） |
| THIRD_PARTY | — | 三件套 + 卡带 FR-E3 红线声明 | 无模拟器/卡带镜像只清单级引用 |

> 字段清单对齐 `wonderswan`（掌机完整产包体例）；Game Gear 与 WonderSwan 同属掌机线，区别在于**彩色液晶屏（带背光）、十字键 + 双动作键 + Start、6 件拆分、GG 卡带（cartridge）** 与 **output_sinks=internal_lcd（单 surface）**。

### assemblies 拆分建议（6 件）

| # | assembly（node_id） | 名称 | 说明 |
|---|---|---|---|
| 1 | case_front | 前壳 | 机身正面，含屏幕窗/十字键位/按键位 |
| 2 | case_back | 后壳 | 机身背面，含电池仓盖/卡带仓 |
| 3 | lcd_panel | 液晶彩屏 | 3.2 英寸背光彩色液晶屏（关机态） |
| 4 | d_pad | 十字键 | 十字方向键，供按压识别 |
| 5 | buttons | 按键 | 双动作键（1/2）+ Start 三键，供按压识别 |
| 6 | cartridge_slot | 卡带槽 | 顶部 GG 卡带槽，供卡带插拔动画 |

> assemblies 对齐任务书「case_front / case_back / lcd_panel / d_pad / buttons / cartridge_slot」6 件（生成器 PARTS 已定），与 39 号预研卡拆分一致；node_id 为**建议命名**（＝node_id），落定须与 02 线目录/建模规范对齐（本卡不登记目录 id）。

### components 拆分建议（3 件挂 case）

| component | 名称 | 挂载 | 说明 |
|---|---|---|---|
| cpu | Z80 主处理器 | case_front | Z80 @3.58MHz（与 Master System 同源）[需核实] |
| vdp | 视频显示处理器 | case_front | 4096 色（同屏 32 色）视频处理器 [需核实] |
| lcd_driver | 背光彩屏驱动 | case_front | 3.2 英寸背光彩屏驱动 IC [需核实] |

> components 覆盖**按键/屏**相关件并挂 case（对齐掌机不单列 mainboard 口径）；component 命名 cpu/vdp/lcd_driver 均为**建议命名**，且**避免与 assemblies 键名（lcd_panel/d_pad/buttons）重名**（参考 wonderswan 产包 components 做法）。

### media_hint 口径说明（GG 卡带 → cartridge）

- Game Gear 使用 **GG 卡带** 介质，schema `media_hint` 枚举**有 `cartridge`**，产包时**直接取 `cartridge`（显式说明，无需降级）**，并在 THIRD_PARTY 显式标注（对齐 GB/GBA 卡带先例）。

## 二、目录方案（G-HH-000009 条目回填）

- **设备包 id**：`game-gear`（任务书口径，建议命名，待 02 线目录规范对齐）。
- **目录条目**：游戏机目录中**既有条目 `G-HH-000009「Game Gear」`**（Sega、1990、planned，taxonomy_path＝游戏机/掌机/其他掌机，influence＝「世嘉彩色掌机，硬件强于 GB 但耗电快，续航短板」，目录实扫已确认）。产包时回填 status→done、device_id→game-gear，**无需新建条目**；本卡**不落地、不登记目录 id、不擅入定案**。

## 三、接口红线（GG 卡带 FR-E3 红线）

- GG 卡带（FR-E3）受版权保护，**不入库、不下载、不随附**，产包仅做清单级引用。
- 真跑模拟器（MAME `gamegear` 驱动候选）时卡带镜像由**用户自备**，获取与授权单独走合规流程（见 `slots/README.md` FR-E3）。
- 若无法合规获取固件，`runtime.emulator` 保守取 `none`（静态 + 卡带插拔 + 按键按压动画演示）。
- 接口层不落地任何二进制：不下载 ROM/BIOS/二进制/贴图，仅以 `media_hint=cartridge` 与 `emulator=none` 描述接口。

## 四、「需核实」清单

| 项 | 内容 | 状态 |
|---|---|---|
| 尺寸 | GG 约 210×38×113 mm；屏幕 3.2 英寸（约 65×49 mm 显示区） | [需核实]（沿用 39 号预研卡） |
| 配色 | 黑色机身 0.10,0.10,0.11 / 屏幕黑 0.02,0.02,0.03 / 深灰按键 0.20,0.20,0.22 等 | [需核实] |
| CPU | Z80 @3.58MHz（与 Master System 同源） | [需核实]（沿用公开资料） |
| 模拟器候选许可 | MAME gamegear 驱动 | [需核实] |
| 介质 | GG 卡带 | [需核实]（media_hint 取 cartridge，有枚举） |

## 五、红线自检

本卡纯准备，不新增/修改任何 gltf、meta.json、annotations、目录 jsonl；未下载 ROM/BIOS/二进制/贴图；参数无来源一律标「需核实」；GG 卡带 FR-E3 红线只清单级引用；本卡**仅新增 40_GameGear产包准备卡.md 一个文件**（TASK-340）。
