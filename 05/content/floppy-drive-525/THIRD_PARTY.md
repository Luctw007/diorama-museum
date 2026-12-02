# THIRD_PARTY.md — 第三方资产许可清册

本文件记录 `floppy-drive-525`（5.25 英寸软驱）内容包中所有资产的来源与许可信息。

> 许可分档四档：`公共领域`（public_domain）、`CC`（cc）、`授权许可`（licensed）、`仅视觉参考`（visual_reference_only）；自产/原创资产标注为 `原创`。第三方条目**必须**填写「来源 URL」与「获取日期」。

| 资产 | 类型 | 许可分档 | 来源 URL | 获取日期 | 说明 |
|---|---|---|---|---|---|
| assemblies/chassis.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子（纯色无贴图） |
| assemblies/bezel.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子 |
| assemblies/read_head.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子 |
| assemblies/stepper_motor.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子 |
| assemblies/eject_mechanism.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子 |
| assemblies/pcb.gltf | 网格 | 原创 | - | - | TASK-335 程序化低模盒子 |
| meta.json / runtime.json / annotations.json / encyclopedia.md 文案 | 文案 | 原创 | - | - | TASK-335 自产文案，未复制任何第三方文章原文 |
| S171 Wikipedia: Floppy disk | 文档 | CC | https://en.wikipedia.org/wiki/Floppy_disk | 2026-11-30 | 事实索引，仅作线索，未复制原文 |
| S172 Wikipedia: Apple II | 文档 | CC | https://en.wikipedia.org/wiki/Apple_II | 2026-11-30 | 事实索引，仅作线索，未复制原文 |
| S173 Computer History Museum | 文档 | 仅视觉参考 | https://www.computerhistory.org/ | 2026-11-30 | 视觉参考，未复制原文、未入库、未贴图 |

## 声明

- 本包内所有几何、文案、运行时配置均为 TASK-335 自产内容，未包含任何真实设备的扫描、照片、ROM、固件、版权材料。
- 上表「CC / 仅视觉参考」条目均为**外部参考资料**，仅用于事实溯源与建模依据，未复制原文、未以图片或纹理形式入库。
- **无模拟器声明**：本设备 `emulator="none"`，为静态展示模式，**不下发、不依赖任何模拟器二进制**；`bios_required=false`、`bios_guide_url=null`。
- **软盘镜像红线**：本设备为可换介质软驱，`media_hint="floppy"` 为**枚举直取**（schema 已定义枚举值，不另造枚举值）。本包**不随附、不下载任何软盘镜像**（.dsk/.do/.po/.woz 等二进制），软盘介质一律**用户自备**；本包不做任何固件/镜像获取。
- **纯存储外设声明**：本设备为纯存储外设，`runtime.output_sinks` 为**空数组**（不产生显示/声音/打印输出），显式写入 meta 与 runtime.json，非缺省漏填。
- **登记体系红线**：本设备为通用软驱（办公与计算外设大类，目录 P-ST-000002），与 Apple II 包内 `disk_ii`（Apple 专属 Disk II 软驱 assembly）**属不同登记体系、不合并、不回填 disk_ii**。
- **接口红线**：软驱与主机控制器间的接口信号（读写/步进/主轴信号）仅**清单级引用**——只登记接口名称与接入关系，不产包、不新建接口节点、不落地引脚/电气/协议参数；接口与信号参数无来源一律标 [需核实]。软驱与主机接线仅为建模示意。
- 商标（厂商标志、型号字样等）仅作用途登记，本包不对其使用方式做任何决策。
