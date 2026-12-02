# THIRD_PARTY.md — 第三方资产许可清册

本文件记录 `dot-matrix-printer`（点阵打印机）内容包中所有资产的来源与许可信息。

> 许可分档四档：`公共领域`（public_domain）、`CC`（cc）、`授权许可`（licensed）、`仅视觉参考`（visual_reference_only）；自产/原创资产标注为 `原创`。第三方条目**必须**填写「来源 URL」与「获取日期」。

| 资产 | 类型 | 许可分档 | 来源 URL | 获取日期 | 说明 |
|---|---|---|---|---|---|
| assemblies/case.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子（纯色无贴图） |
| assemblies/print_head.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子 |
| assemblies/platen.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子 |
| assemblies/ribbon_cartridge.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子 |
| assemblies/paper_feed.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子 |
| assemblies/pcb.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子 |
| meta.json / runtime.json / annotations.json / encyclopedia.md 文案 | 文案 | 原创 | - | - | TASK-335 自产文案，未复制任何第三方文章原文 |
| S181 Wikipedia: Dot matrix printer | 文档 | CC | https://en.wikipedia.org/wiki/Dot_matrix_printer | 2026-11-30 | 事实索引，仅作线索，未复制原文 |
| S182 Wikipedia: Apple II | 文档 | CC | https://en.wikipedia.org/wiki/Apple_II | 2026-11-30 | 事实索引，仅作线索，未复制原文 |
| S183 Computer History Museum | 文档 | 仅视觉参考 | https://www.computerhistory.org/ | 2026-11-30 | 视觉参考，未复制原文、未入库、未贴图 |

## 声明

- 本包内所有几何、文案、运行时配置均为 TASK-335 自产内容，未包含任何真实设备的扫描、照片、ROM、固件、版权材料。
- 上表「CC / 仅视觉参考」条目均为**外部参考资料**，仅用于事实溯源与建模依据，未复制原文、未以图片或纹理形式入库。
- **无模拟器声明**：本设备 `emulator="none"`，为静态展示模式，**不下发、不依赖任何模拟器二进制**；`bios_required=false`、`bios_guide_url=null`。
- **无介质声明**：本设备 `media_hint="none"`（显式说明）：纯输出外设，不携带任何 ROM/卡带/磁盘/磁带/光盘介质；色带/纸张非存储介质。本包**不下载、不入库任何 ROM/BIOS/二进制/贴图/固件**。
- **纯输出外设声明**：打印输出落在纸面（非电信号 sink），`runtime.output_sinks` 为**空数组**，不设 video/audio/led 投放（显式写入 meta 与 runtime.json，非缺省漏填）。
- **接口红线**：Apple II 原版**无原生打印机接口**，打印需经八扩展槽插卡（**SSC 串行卡**或**并行接口卡**）挂接——本包**仅清单级登记该挂接关系，不产扩展卡、不新建接口节点、不落地引脚/电气/协议参数**；SSC 串行卡的 ROM 不随附、不下载。接口与信号参数无来源一律标 [需核实]。
- 商标（打印机品牌标志、型号字样等）仅作用途登记，本包不对其使用方式做任何决策。
