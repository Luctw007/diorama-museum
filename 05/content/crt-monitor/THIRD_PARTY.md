# THIRD_PARTY.md — 第三方资产许可清册

本文件记录 `crt-monitor`（CRT 显示器）内容包中所有资产的来源与许可信息。

> 许可分档四档：`公共领域`（public_domain）、`CC`（cc）、`授权许可`（licensed）、`仅视觉参考`（visual_reference_only）；自产/原创资产标注为 `原创`。第三方条目**必须**填写「来源 URL」与「获取日期」。

| 资产 | 类型 | 许可分档 | 来源 URL | 获取日期 | 说明 |
|---|---|---|---|---|---|
| assemblies/tube.gltf | 网格 | 原创 | - | - | TASK-330-G 程序化低模盒子（纯色无贴图） |
| assemblies/bezel.gltf | 网格 | 原创 | - | - | TASK-330-G 程序化低模盒子 |
| assemblies/chassis.gltf | 网格 | 原创 | - | - | TASK-330-G 程序化低模盒子 |
| assemblies/control_panel.gltf | 网格 | 原创 | - | - | TASK-330-G 程序化低模盒子 |
| assemblies/base.gltf | 网格 | 原创 | - | - | TASK-330-G 程序化低模盒子 |
| meta.json / runtime.json / annotations.json / encyclopedia.md 文案 | 文案 | 原创 | - | - | TASK-330-G 自产文案，未复制任何第三方文章原文 |
| S161 Wikipedia: Cathode-ray tube | 文档 | CC | https://en.wikipedia.org/wiki/Cathode-ray_tube | 2026-11-28 | 事实索引，仅作线索，未复制原文 |
| S162 Wikipedia: Apple II | 文档 | CC | https://en.wikipedia.org/wiki/Apple_II | 2026-11-28 | 事实索引，仅作线索，未复制原文 |
| S163 Computer History Museum | 文档 | 仅视觉参考 | https://www.computerhistory.org/ | 2026-11-28 | 视觉参考，未复制原文、未入库、未贴图 |

## 声明

- 本包内所有几何、文案、运行时配置均为 TASK-330-G 自产内容，未包含任何真实设备的扫描、照片、ROM、固件、版权材料。
- 上表「CC / 仅视觉参考」条目均为**外部参考资料**，仅用于事实溯源与建模依据，未复制原文、未以图片或纹理形式入库。
- **无模拟器声明**：本设备 `emulator="none"`，为静态展示 + 原理动画演示模式，**不下发、不依赖任何模拟器二进制**；`bios_required=false`、`bios_guide_url=null`。
- **无介质声明**：本设备 `media_hint="none"`，**不含任何 ROM / BIOS / 固件 / 磁盘镜像等介质文件**；`media_hint=none` 为显式说明，不新增、不修改任何介质字段，仅以程序化低模网格与原创文案呈现。
- **输出端声明**：本设备为纯输出外设，`runtime.output_sinks` 仅单视频 `crt_display`（无 audio），只输出视频、不输出声音。
- **接口红线**：本显示器经 Apple II 主板 `video_connector`（RCA 视频输出座）接收 RCA 复合视频（NTSC）信号，属**清单级引用**——只登记接口名称与接入关系，不产包、不新建接口节点、不落地引脚/电气/协议参数；接口与信号参数无来源一律标 [需核实]。
- 商标（显示器品牌标志、型号字样等）仅作用途登记，本包不对其使用方式做任何决策。
