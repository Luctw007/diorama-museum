# THIRD_PARTY.md — 第三方资产许可清册

本文件记录 `monochrome-monitor`（单色显示器）内容包中所有资产的来源与许可信息。

> 许可分档只允许五档：`公共领域`、`CC`、`授权许可`、`仅视觉参考`、`原创`；自产/原创资产标注为 `原创`。第三方条目**必须**填写「来源 URL」与「获取日期」。

| 资产 | 类型 | 许可分档 | 来源 URL | 获取日期 | 说明 |
|---|---|---|---|---|---|
| assemblies/tube.gltf | 网格 | 原创 | - | - | TASK-330-I 程序化低模（单色显像管，绿/琥珀荧光屏面） |
| assemblies/bezel.gltf | 网格 | 原创 | - | - | TASK-330-I 程序化低模（前边框） |
| assemblies/chassis.gltf | 网格 | 原创 | - | - | TASK-330-I 程序化低模（机箱） |
| assemblies/control_panel.gltf | 网格 | 原创 | - | - | TASK-330-I 程序化低模（控制面板旋钮） |
| assemblies/base.gltf | 网格 | 原创 | - | - | TASK-330-I 程序化低模（底座） |
| meta.json / runtime.json / annotations.json / encyclopedia.md / MESHES.md 文案 | 文案 | 原创 | - | - | TASK-330-I 自产文案，未复制任何第三方文章原文 |
| S161 Wikipedia: Computer monitor | 文档 | CC | https://en.wikipedia.org/wiki/Computer_monitor | 2026-11-28 | 事实索引，仅作线索，未复制原文 |
| S162 Wikipedia: Apple II | 文档 | CC | https://en.wikipedia.org/wiki/Apple_II | 2026-11-28 | 事实索引，仅作线索，未复制原文 |
| S163 Computer History Museum | 文档 | 仅视觉参考 | https://www.computerhistory.org/ | 2026-11-28 | 视觉参考，未复制原文、未入库、未贴图 |

## 声明

- 本包内所有几何、文案、运行时配置均为 TASK-330-I 自产内容，未包含任何真实设备的扫描、照片、ROM、固件、贴图或版权材料。
- 上表「CC / 仅视觉参考」条目均为**外部参考资料**，仅用于事实溯源与建模依据，未复制原文、未以图片或纹理形式入库。
- **无模拟器声明**：本设备 `emulator="none"`，为静态展示 + 原理动画演示模式，**不下发、不依赖任何模拟器二进制**；`bios_required=false`、`bios_guide_url=null`。
- **输出端 media_hint=none 显式说明**：本设备为纯显示外设（输出端设备），`runtime.media_hint="none"` 为**显式说明「无任何 ROM / BIOS / 卡带 / 磁盘 / 磁带 / 光盘等存储介质」**，与 Apple II 主机包的 `media_hint="floppy"` 无涉；本包不新增、不修改任何 media_hint 字段。
- **无音频输出声明**：本设备无扬声器、无伴音，`runtime.output_sinks` 仅单视频投放 `crt_display`（type=video、format=rgba8），**不含任何 audio sink**。
- **接口 RCA/NTSC 清单级引用红线**：本设备经 Apple II 主板 `video_connector`（RCA 复合视频 / NTSC）接收信号，本包**仅清单级引用**该接口名称与接入关系，不产包、不新建接口节点、不落地运行时接线资产；接口引脚 / 电平 / 制式 / 信号参数无来源处一律标 `[需核实]`。
- 商标（IBM / Apple 等品牌名、型号字样）仅作用途登记，本包不对其使用方式做任何决策。
