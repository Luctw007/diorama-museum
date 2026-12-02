# THIRD_PARTY.md — 第三方资产许可清册

本文件记录 `game-gear`（Game Gear）内容包中所有资产的来源与许可信息。

> 许可分档四档：`公共领域`（public_domain）、`CC`（cc）、`授权许可`（licensed）、`仅视觉参考`（visual_reference_only）；自产/原创资产标注为 `原创`。第三方条目**必须**填写「来源 URL」与「获取日期」。

| 资产 | 类型 | 许可分档 | 来源 URL | 获取日期 | 说明 |
|---|---|---|---|---|---|
| assemblies/case_front.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| assemblies/case_back.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| assemblies/lcd_panel.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| assemblies/d_pad.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| assemblies/buttons.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| assemblies/cartridge_slot.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| meta.json / runtime.json / annotations.json / encyclopedia.md 文案 | 文案 | 原创 | - | - | TASK-340 自产文案，未复制任何第三方文章原文 |
| S181 Wikipedia: Game Gear | 文档 | CC | https://en.wikipedia.org/wiki/Game_Gear | 2026-12-02 | 事实索引，仅作线索，未复制原文 |
| S182 Wikipedia: Sega | 文档 | CC | https://en.wikipedia.org/wiki/Sega | 2026-12-02 | 事实索引，仅作线索，未复制原文 |
| S183 Computer History Museum | 文档 | 仅视觉参考 | https://www.computerhistory.org/ | 2026-12-02 | 视觉参考，未复制原文、未入库、未贴图 |

## 声明

- 本包内所有几何、文案、运行时配置均为 TASK-340 自产内容，未包含任何真实设备的扫描、照片、ROM、固件内容或版权材料。
- 上表「CC / 仅视觉参考」条目均为**外部参考资料**，仅用于事实溯源与建模依据，未复制原文、未以图片或纹理形式入库。
- **Game Gear 卡带 FR-E3 红线**：GG 卡带（FR-E3）受版权保护，**不入库、不下载、不随附**，本包仅做清单级引用；真跑模拟器（MAME `gamegear` 驱动候选）时卡带镜像由用户自备，获取与授权单独走合规流程（见 `slots/README.md` FR-E3）。因无法合规获取固件，本包 `emulator="none"`（保守，静态 + 卡带插拔 + 按键按压动画演示），`bios_required=false`、`bios_guide_url=null`。
- **模拟器候选需核实**：MAME `gamegear` 等 Game Gear 模拟器候选的许可状态标「需核实」，本包不下发任何模拟器二进制。
- **介质声明**：本设备使用 **GG 卡带**介质，schema `media_hint` 枚举有 `cartridge`，故本包直接取 `media_hint="cartridge"`（无需降级，显式说明）；本包**不含任何固件 / 系统 ROM / 卡带镜像等介质文件**，仅以程序化低模网格与原创文案呈现。
- **surface 枚举口径说明**：任务书 `output_sinks` 曾写作 `internal_lcd`，经与 02 线 schema 对齐，`internal_lcd` 不在 `surface` 命名枚举内，本包按 schema 枚举取 `handheld_lcd`（掌机内置液晶屏，单 surface），并在此显式注明差异。
- 商标（Sega、Game Gear 标志等）仅作用途登记，本包不对其使用方式做任何决策。
