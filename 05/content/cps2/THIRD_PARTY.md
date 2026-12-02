# THIRD_PARTY.md — 第三方资产许可清册（cps2）

本文件记录 `cps2`（Capcom CPS-2 基板）内容包中所有资产的来源与许可信息。

> 许可分档四档（见《内容包规范 v0.2.1》第八章）：
> `公共领域`（public_domain）、`CC`（cc）、`授权许可`（licensed）、`仅视觉参考`（visual_reference_only）；
> 自产/原创资产标注为 `原创`。第三方条目**必须**填写「来源 URL」与「获取日期」。

| 资产 | 类型 | 许可分档 | 来源 URL | 获取日期 | 说明 |
|---|---|---|---|---|---|
| assemblies/mainboard.gltf | 网格 | 原创 | - | - | TASK-335-I 自产低模（程序化盒子几何，无贴图） |
| assemblies/cpu.gltf | 网格 | 原创 | - | - | TASK-335-I 自产低模（程序化盒子几何，无贴图） |
| assemblies/graphics_chip.gltf | 网格 | 原创 | - | - | TASK-335-I 自产低模（程序化盒子几何，无贴图） |
| assemblies/qsound_board.gltf | 网格 | 原创 | - | - | TASK-335-I 自产低模（程序化盒子几何，无贴图） |
| assemblies/rom_board.gltf | 网格 | 原创 | - | - | TASK-335-I 自产低模（程序化盒子几何，无贴图） |
| meta.json / runtime.json / annotations.json 文案 | 文案 | 原创 | - | - | TASK-335-I 自产文案，未复制任何第三方文章原文 |
| Wikipedia: CP System II | 文档 | CC | https://en.wikipedia.org/wiki/CP_System_II | 2026-11-30 | 事实索引，仅作线索，未复制原文 |
| Wikipedia: Capcom | 文档 | CC | https://en.wikipedia.org/wiki/Capcom | 2026-11-30 | 事实索引，仅作线索，未复制原文 |
| Computer History Museum | 文档 | 仅视觉参考 | https://www.computerhistory.org/collections/ | 2026-11-30 | 仅视觉参考，未复制原文、未以图片或纹理入库 |

## 声明

- 本包内所有几何、文案、运行时配置均为 TASK-335-I 自产内容（gltf 为程序化盒子低模），未包含任何真实设备的扫描、照片、ROM、固件、卡带镜像或版权材料。
- 上表「CC / 仅视觉参考」条目均为**外部参考资料**，仅用于事实溯源与视觉参考，未复制原文、未以图片或纹理形式入库。
- **街机 ROM 红线 FR-E3**：本包不下载、不入库任何 ROM/BIOS 文件；runtime `emulator` 保守取 `none`、`media_hint` 取 `cartridge` 枚举直取；MAME `cps2` 驱动候选一律标 [需核实]，真跑模拟器时 ROM 由用户自备，获取与授权单独走合规流程。
- 基板参数（处理器型号/主频、分辨率、音源芯片型号、QSound 固件等）无权威来源处，一律标「需核实」。
- 商标（"Capcom"、"CPS-2"、"Street Fighter Alpha"、"Darkstalkers" 字样等）仅作用途登记，本包不对其使用方式做任何决策（见 FR-J2，待法律意见）。
