# THIRD_PARTY.md — 第三方资产许可清册

本文件记录 `dial-up-modem`（调制解调器）内容包中所有资产的来源与许可信息。

> 许可分档四档：`公共领域`（public_domain）、`CC`（cc）、`授权许可`（licensed）、`仅视觉参考`（visual_reference_only）；自产/原创资产标注为 `原创`。第三方条目**必须**填写「来源 URL」与「获取日期」。

| 资产 | 类型 | 许可分档 | 来源 URL | 获取日期 | 说明 |
|---|---|---|---|---|---|
| assemblies/case.gltf | 网格 | 原创 | - | - | TASK-340-N 程序化低模盒子（纯色无贴图） |
| assemblies/rj11_jack.gltf | 网格 | 原创 | - | - | TASK-340-N 程序化低模盒子 |
| assemblies/led_panel.gltf | 网格 | 原创 | - | - | TASK-340-N 程序化低模盒子 |
| assemblies/switch.gltf | 网格 | 原创 | - | - | TASK-340-N 程序化低模盒子 |
| assemblies/pcb.gltf | 网格 | 原创 | - | - | TASK-340-N 程序化低模盒子 |
| assemblies/base.gltf | 网格 | 原创 | - | - | TASK-340-N 程序化低模盒子 |
| meta.json / runtime.json / annotations.json / encyclopedia.md 文案 | 文案 | 原创 | - | - | TASK-340-N 自产文案，未复制任何第三方文章原文 |
| S201 Wikipedia: Modem | 文档 | CC | https://en.wikipedia.org/wiki/Modem | 2026-12-02 | 事实索引，仅作线索，未复制原文 |
| S202 Wikipedia: Hayes Microcomputer Products | 文档 | CC | https://en.wikipedia.org/wiki/Hayes_Microcomputer_Products | 2026-12-02 | 事实索引，仅作线索，未复制原文 |
| S203 Wikipedia: Apple II | 文档 | CC | https://en.wikipedia.org/wiki/Apple_II | 2026-12-02 | 事实索引，仅作线索，未复制原文 |
| S204 Computer History Museum | 文档 | 仅视觉参考 | https://www.computerhistory.org/ | 2026-12-02 | 视觉参考，未复制原文、未入库、未贴图 |

## 声明

- 本包内所有几何、文案、运行时配置均为 TASK-340-N 自产内容，未包含任何真实设备的扫描、照片、ROM、固件、版权材料。
- 上表「CC / 仅视觉参考」条目均为**外部参考资料**，仅用于事实溯源与建模依据，未复制原文、未以图片或纹理形式入库。
- **无模拟器声明**：本设备 `emulator="none"`，为静态展示模式，**不下发、不依赖任何模拟器二进制**；`bios_required=false`、`bios_guide_url=null`。
- **无媒体声明**：本设备为**纯通信外设**，无软盘/磁带/卡带/光盘等任何可换介质，`media_hint="none"` 为**枚举直取**（schema 已定义枚举值 `none`，不另造枚举值、不新增枚举项）；显式说明「无媒体」而非缺省漏填。
- **纯通信外设声明**：本设备不产生显示/声音/打印输出，`runtime.output_sinks` 为**空数组**，显式写入 meta 与 runtime.json，非缺省漏填。
- **固件红线**：拨号调制解调器实机含内部固件/ROM，本包**不随附、不下载任何固件/ROM/二进制**，一律**用户自备**；`bios_required=false` 仅表示「本包不载入固件」，不表示「实机无固件」。
- **登记体系红线**：本设备为通用拨号调制解调器（办公与计算外设大类，目录 P-IN-000021），与 Apple II 包内任何 assembly **属不同登记体系、不合并、不回填**。
- **接口红线**：本设备经 **RS-232 串口**与主机通信，Apple II 原版无原生串口，须经八扩展槽插 **SSC 串行卡（Super Serial Card）** 挂接。本包对 SSC 串行卡及 RS-232 接口信号仅**清单级引用**——只登记接口名称与接入关系，不产包、不新建接口节点、不落地引脚/电气/协议参数；接口与信号参数无来源一律标 [需核实]。本设备与主机的接线仅为建模示意。
- 商标（厂商标志、型号字样等）仅作用途登记，本包不对其使用方式做任何决策。
