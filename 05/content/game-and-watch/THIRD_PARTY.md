# THIRD_PARTY.md — 第三方资产许可清册

本文件记录 `game-and-watch`（Game & Watch）内容包中所有资产的来源与许可信息。

> 许可分档四档：`公共领域`（public_domain）、`CC`（cc）、`授权许可`（licensed）、`仅视觉参考`（visual_reference_only）；自产/原创资产标注为 `原创`。第三方条目**必须**填写「来源 URL」与「获取日期」。

| 资产 | 类型 | 许可分档 | 来源 URL | 获取日期 | 说明 |
|---|---|---|---|---|---|
| assemblies/case_front.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| assemblies/case_back.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| assemblies/lcd_panel.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| assemblies/buttons.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| assemblies/pcb.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| assemblies/battery_compartment.gltf | 网格 | 原创 | - | - | TASK-340 程序化低模盒子 |
| meta.json / runtime.json / annotations.json / encyclopedia.md 文案 | 文案 | 原创 | - | - | TASK-340 自产文案，未复制任何第三方文章原文 |
| S171 Wikipedia: Game & Watch | 文档 | CC | https://en.wikipedia.org/wiki/Game_%26_Watch | 2026-12-02 | 事实索引，仅作线索，未复制原文 |
| S172 Wikipedia: Gunpei Yokoi | 文档 | CC | https://en.wikipedia.org/wiki/Gunpei_Yokoi | 2026-12-02 | 事实索引，仅作线索，未复制原文 |
| S173 Computer History Museum | 文档 | 仅视觉参考 | https://www.computerhistory.org/ | 2026-12-02 | 视觉参考，未复制原文、未入库、未贴图 |

## 声明

- 本包内所有几何、文案、运行时配置均为 TASK-340 自产内容，未包含任何真实设备的扫描、照片、ROM、固件内容或版权材料。
- 上表「CC / 仅视觉参考」条目均为**外部参考资料**，仅用于事实溯源与建模依据，未复制原文、未以图片或纹理形式入库。
- **Game & Watch 内置固化 ROM 红线**：Game & Watch 内置固化 ROM 受版权保护，**不入库、不下载、不随附**，本包仅做清单级引用（设备包 `G-HH-000001` 对应 `game-and-watch`，其余系列型号 `G-HH-000002~000006` 等仅清单级引用、不逐一产包）；真跑模拟器（MAME `gnw_ball` 驱动候选）时固化 ROM 由用户自备，获取与授权单独走合规流程。因无法合规获取固件，本包 `emulator="none"`（保守，静态 + 翻盖开合 + 按键按压动画演示），`bios_required=false`、`bios_guide_url=null`。
- **模拟器候选需核实**：MAME `gnw_ball` 等 Game & Watch 模拟器候选的许可状态标「需核实」，本包不下发任何模拟器二进制。
- **无介质声明**：本设备使用**内置固化游戏**、无卡带/光盘，schema `media_hint` 枚举**无「内置固化」值**，故本包取 `media_hint="none"`（无介质降级处理，显式说明）；本包**不含任何固件 / 系统 ROM / 卡带镜像等介质文件**，仅以程序化低模网格与原创文案呈现。
- **surface 枚举口径说明**：任务书 `output_sinks` 曾写作 `internal_lcd`，经与 02 线 schema 对齐，`internal_lcd` 不在 `surface` 命名枚举内，本包按 schema 枚举取 `handheld_lcd`（掌机内置液晶屏，单 surface），并在此显式注明差异。
- 商标（Nintendo、Game & Watch 标志等）仅作用途登记，本包不对其使用方式做任何决策。
