# THIRD_PARTY.md — 第三方资产许可清册（sega-system16）

本文件记录 `sega-system16`（Sega System 16 基板）内容包中所有资产的来源与许可信息。

> 许可分档五档（见《内容包规范 v0.2.1》第八章）：
> `公共领域`（public_domain）、`CC`（cc）、`授权许可`（licensed）、`仅视觉参考`（visual_reference_only）；
> 自产/原创资产标注为 `原创`。第三方条目**必须**填写「来源 URL」与「获取日期」。

| 资产 | 类型 | 许可分档 | 来源 URL | 获取日期 | 说明 |
|---|---|---|---|---|---|
| assemblies/mainboard.gltf | 网格 | 原创 | - | - | TASK-310-Q 自产低模（程序化盒子，纯色无贴图） |
| assemblies/cpu.gltf | 网格 | 原创 | - | - | TASK-310-Q 自产低模（程序化盒子，纯色无贴图） |
| assemblies/graphics_chip.gltf | 网格 | 原创 | - | - | TASK-310-Q 自产低模（程序化盒子，纯色无贴图） |
| assemblies/sound_module.gltf | 网格 | 原创 | - | - | TASK-310-Q 自产低模（程序化盒子，纯色无贴图） |
| assemblies/rom_board.gltf | 网格 | 原创 | - | - | TASK-310-Q 自产低模（程序化盒子，纯色无贴图） |
| meta.json / runtime.json / annotations.json 文案 | 文案 | 原创 | - | - | TASK-330-E 自产文案，未复制任何第三方文章原文 |
| Wikipedia: Sega System 16 | 文档 | CC | https://en.wikipedia.org/wiki/Sega_System_16 | 2026-11-28 | 事实索引，仅作线索，未复制原文 |
| Wikipedia: Sega | 文档 | CC | https://en.wikipedia.org/wiki/Sega | 2026-11-28 | 事实索引，仅作线索，未复制原文 |
| Computer History Museum | 文档 | 仅视觉参考 | https://www.computerhistory.org/ | 2026-11-28 | 视觉参考，仅作线索，未复制原文 |

## 声明

- 本包内所有几何、文案、运行时配置均为 TASK-310-Q / TASK-330-E 自产内容，未包含任何真实设备的扫描、照片、ROM、固件、基板镜像或版权材料。
- 上表「CC / 仅视觉参考」条目均为**外部参考资料**，仅用于事实溯源，未复制原文、未以图片或纹理形式入库。
- **街机 ROM 红线（FR-E3）**：本包不含任何 ROM/BIOS 内容，模拟器候选 MAME `sys16` 驱动仅作清单级引用并标 [需核实]；真跑时 ROM 由用户自备，获取与授权单独走合规流程。
- **基板参数无来源标需核实**：68000 主频、分辨率、音源型号、图形 IC 型号等参数无公开权威来源，一律在文案中标注「需核实」。
- ROM 板只做几何与说明，**不含任何 ROM 内容**（红线，同 FR-E3）。
- 商标（"Sega"、"System 16" 字样等）仅作用途登记，本包不对其使用方式做任何决策（见 FR-J2，待法律意见）。
