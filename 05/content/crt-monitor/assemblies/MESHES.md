# MESHES.md — 网格清单与制作口径（低模）

> TASK-330-G：`crt-monitor`（CRT 显示器）低模 5 件 gltf（程序化盒子几何，多材质分色，baseColorFactor 纯色无贴图）。
> 节点名 = node_id（R-090 契约）。

## 网格清单（低模）

| 文件 | 节点名 | 顶点数 | 三角面数 | 材质数 | 内容 |
|---|---|---|---|---|---|
| tube.gltf | tube | 104 | 156 | 5 | 显像管：曲面屏面玻璃 + 玻壳锥体/颈部 + 前屏深灰框 + 金属阳极/偏转件 + 电子枪黑件 |
| bezel.gltf | bezel | 104 | 156 | 5 | 前边框：米白塑料前框 + 深灰面板条 + 屏窗 + 黑色按键/散热件 + 金属饰件/芯片 |
| chassis.gltf | chassis | 104 | 156 | 3 | 机箱：米白后壳主体 + 深灰面板/盖板 + 黑色散热孔/脚垫 |
| control_panel.gltf | control_panel | 104 | 156 | 6 | 控制面板：深灰面板条 + 米白下沿 + 亮度/对比度旋钮（btn）+ 黑色开关 + 芯片 + 内部绿 PCB |
| base.gltf | base | 104 | 156 | 5 | 底座：米白支架主体 + 深灰面板 + 黑色脚垫/铰链 + 芯片 + 内部绿 PCB |

> 面数 = 顶点数 × 1.5（每盒 8 顶点 / 12 三角面）。均 104 顶点、156 三角面，>100 顶点且 <4000 顶点，保持低模口径。

## 材质清单（baseColorFactor，无贴图、无外部文件）

| 材质 | baseColorFactor | 用途 |
|---|---|---|
| body 米白 | (0.88, 0.86, 0.80) | 机箱/前边框/底座米白塑料主体 |
| panel 深灰 | (0.25, 0.25, 0.28) | 面板条 / 前屏深灰框 / 盖板 |
| glass 屏幕玻璃 | (0.08, 0.10, 0.13) | 显像管屏面玻璃（近黑） |
| black 黑塑料 | (0.05, 0.05, 0.06) | 开关 / 按键 / 散热孔 / 脚垫 / 玻壳颈 |
| pcb 绿 | (0.08, 0.25, 0.12) | 内部电路板 |
| chip 芯片黑 | (0.05, 0.05, 0.05) | 芯片 / IC / 电子枪黑件 |
| psu 金属银灰 | (0.60, 0.62, 0.65) | 阳极 / 偏转件 / 金属饰件 |
| btn 旋钮 | (0.20, 0.20, 0.22) | 亮度 / 对比度调节旋钮 |

## 与 node_id 对应表

| mesh_ref | node_id |
|---|---|
| assemblies/tube.gltf | tube |
| assemblies/bezel.gltf | bezel |
| assemblies/chassis.gltf | chassis |
| assemblies/control_panel.gltf | control_panel |
| assemblies/base.gltf | base |

## 制作口径

- **低模**：程序化盒子几何，多材质分色表达部件，不做贴图、不做复杂曲面。
- **坐标**：模型原点在装配体原点，Y 向上、面朝 -Z（对齐 205-A CRT 低模口径）。
- **尺寸比例**：沿用 30 号预研卡「tube / bezel / chassis / control_panel / base」5 件拆分与公开近似值（显像管约 12–14 英寸对角），正式建模前需实测定值（无来源标「需核实」）。
- **识别件**：
  - **tube 显像管识别件**：锥形玻璃管 + 曲面屏面，是「CRT 显示器」一眼可辨的核心。
  - **control_panel 旋钮识别件**：亮度/对比度旋钮，为操作识别件，可作「旋钮调节」演示。
- **接口红线**：本显示器经 Apple II 主板 `video_connector`（RCA 视频输出座）接收 RCA 复合视频（NTSC）信号，属于**清单级引用**：本包只登记接口名称与接入关系，不产包、不新建接口节点、不落地引脚定义/电气参数/协议文档（无来源一律标 [需核实]）；线缆对接仅为建模示意。
- **纯输出外设**：本设备无固件、无存储介质、只输出视频不输出声音；`runtime.emulator=none`、`runtime.media_hint=none`、`runtime.output_sinks` 仅单视频 `crt_display`（无 audio），均显式写入 meta。
- **校验**：5 件 gltf JSON 解析 + base64 解码字节数 == byteLength 全 OK；顶点数 104（>100 且 <4000）；baseColorFactor 全部 0–1。
