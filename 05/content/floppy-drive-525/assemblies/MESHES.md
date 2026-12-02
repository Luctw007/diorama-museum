# MESHES.md — 网格清单与制作口径（低模）

> TASK-335-N：`floppy-drive-525`（5.25 英寸软驱）低模 6 件 gltf（程序化盒子几何，多材质分色，baseColorFactor 纯色无贴图）。
> 节点名 = node_id（R-090 契约）。

## 网格清单（低模）

| 文件 | 节点名 | 顶点数 | 三角面数 | 材质数 | 内容 |
|---|---|---|---|---|---|
| chassis.gltf | chassis | 120 | 180 | 6 | 外壳：米黄金属/塑料主体 + 深灰侧板 + 黑色底座/散热件 + 绿色 PCB |
| bezel.gltf | bezel | 112 | 168 | 7 | 前面板：米白面板 + 黑色槽口/活动门 + 红色读写指示灯 + 深灰装饰条 |
| read_head.gltf | read_head | 112 | 168 | 7 | 读写头：金属磁头组件 + 深灰滑块 + 磁头缝隙 + 排线 |
| stepper_motor.gltf | stepper_motor | 112 | 168 | 7 | 步进电机：金属电机体 + 丝杆导杆 + 金脚 + 底座 |
| eject_mechanism.gltf | eject_mechanism | 112 | 168 | 6 | 弹出机构：黑色滑轨/锁扣 + 深灰面板 + 金属顶杆 |
| pcb.gltf | pcb | 112 | 168 | 8 | 电路板：绿色 PCB + 芯片 + 金手指排座 + 电容/接口件 |

> 面数 = 顶点数 × 1.5（每盒 8 顶点 / 12 三角面）。chassis 120 顶点、其余 112 顶点，均 >100 顶点且 <4000 顶点，保持低模口径。

## 材质清单（baseColorFactor，无贴图、无外部文件）

| 材质 | baseColorFactor | 用途 |
|---|---|---|
| body 米黄 | (0.80, 0.76, 0.66) | 外壳/前面板米黄塑料主体 |
| panel 深灰 | (0.25, 0.25, 0.28) | 侧板 / 面板条 / 装饰条 / 滑块 |
| black 黑塑料 | (0.05, 0.05, 0.06) | 槽口 / 活动门 / 锁扣 / 底座 / 散热件 |
| pcb 绿 | (0.08, 0.25, 0.12) | 电路板基板 |
| chip 芯片黑 | (0.05, 0.05, 0.05) | 芯片 / IC / 磁头缝隙 |
| psu 金属银灰 | (0.60, 0.62, 0.65) | 电机体 / 丝杆 / 顶杆 / 电容 |
| btn 按钮 | (0.20, 0.20, 0.22) | 弹出键 |
| white 白 | (0.90, 0.90, 0.90) | 前面板字面装饰 |
| red 红 | (0.70, 0.10, 0.10) | 读写指示灯 |
| gold 金 | (0.80, 0.65, 0.20) | 金脚 / 金手指排座 |

## 与 node_id 对应表

| mesh_ref | node_id |
|---|---|
| assemblies/chassis.gltf | chassis |
| assemblies/bezel.gltf | bezel |
| assemblies/read_head.gltf | read_head |
| assemblies/stepper_motor.gltf | stepper_motor |
| assemblies/eject_mechanism.gltf | eject_mechanism |
| assemblies/pcb.gltf | pcb |

## 制作口径

- **低模**：程序化盒子几何，多材质分色表达部件，不做贴图、不做复杂曲面。
- **坐标**：模型原点在装配体原点，Y 向上、面朝 -Z（对齐低模口径）。
- **尺寸比例**：沿用 35/36 号预研卡「chassis / bezel / read_head / stepper_motor / eject_mechanism / pcb」6 件拆分与公开近似值（外壳约 146×41×203 mm），正式建模前需实测定值（无来源标「需核实」）。
- **识别件**：
  - **read_head 软盘读写头识别件**：贴紧盘片的读写磁头组件，是「软盘驱动器」一眼可辨的核心。
  - **stepper_motor 步进电机识别件**：驱动磁头径向步进定位的机构，可作「磁头寻道」示意。
- **接口红线**：软驱与主机控制器间的接口信号（读写/步进/主轴）属**清单级引用**：本包只登记接口名称与接入关系，不产包、不新建接口节点、不落地引脚定义/电气参数/协议文档（无来源一律标 [需核实]）；接线仅为建模示意。
- **纯存储外设**：本设备无固件、无输出；`runtime.emulator=none`、`runtime.media_hint=floppy`（枚举直取）、`runtime.output_sinks=[]`（空数组）均显式写入 meta；软盘镜像不随附、不下载（红线见 THIRD_PARTY.md）。
- **校验**：6 件 gltf JSON 解析 + base64 解码字节数 == byteLength 全 OK；顶点数 112–120（>100 且 <4000）；baseColorFactor 全部 0–1。
