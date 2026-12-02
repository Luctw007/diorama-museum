# MESHES.md — 网格清单与制作口径（低模）

> TASK-335-P：`dot-matrix-printer`（点阵打印机）低模 6 件 gltf（程序化盒子几何，多材质分色，baseColorFactor 纯色无贴图）。
> 节点名 = node_id（R-090 契约）。

## 网格清单（低模）

| 文件 | 节点名 | 顶点数 | 三角面数 | 材质数 | 内容 |
|---|---|---|---|---|---|
| case.gltf | case | 128 | 192 | 7 | 外壳：米黄塑料主体 + 深灰面板/盖板 + 黑色进纸口/脚垫 + 按键与红色指示灯 |
| print_head.gltf | print_head | 128 | 192 | 8 | 打印头：黑色头体 + 深灰导轨座 + 9 根金色撞针 + 金属驱动件 |
| platen.gltf | platen | 112 | 168 | 6 | 滚筒：黑色橡胶压纸轴 + 金属轴芯/端盖 + 深灰托架 |
| ribbon_cartridge.gltf | ribbon_cartridge | 112 | 168 | 7 | 色带盒：黑色盒体 + 红色色带条 + 白色标贴 + 金属卡扣 |
| paper_feed.gltf | paper_feed | 112 | 168 | 7 | 走纸机构：白色纸张 + 黑色牵引辊/链轮 + 深灰侧板 + 金属走纸电机 |
| pcb.gltf | pcb | 120 | 180 | 7 | 电路板：绿色 PCB + 芯片 + 金手指接口 + 电容/连接器 |

> 面数 = 顶点数 × 1.5（每盒 8 顶点 / 12 三角面）。case/print_head 128 顶点、platen/ribbon_cartridge/paper_feed 112 顶点、pcb 120 顶点，均 >100 顶点且 <4000 顶点，保持低模口径。

## 材质清单（baseColorFactor，无贴图、无外部文件）

| 材质 | baseColorFactor | 用途 |
|---|---|---|
| body 米黄 | (0.82, 0.78, 0.70) | 外壳米黄塑料主体 |
| panel 深灰 | (0.25, 0.25, 0.28) | 面板条 / 盖板 / 导轨座 / 侧板 |
| black 黑塑料 | (0.05, 0.05, 0.06) | 头体 / 滚筒 / 盒体 / 脚垫 / 进纸口 |
| pcb 绿 | (0.08, 0.25, 0.12) | 电路板基板 |
| chip 芯片黑 | (0.05, 0.05, 0.05) | 芯片 / IC |
| psu 金属银灰 | (0.60, 0.62, 0.65) | 轴芯 / 驱动件 / 电机 / 电容 |
| btn 按钮 | (0.20, 0.20, 0.22) | 操作按键 |
| white 白 | (0.93, 0.93, 0.93) | 纸张 / 标贴 |
| red 红 | (0.70, 0.10, 0.10) | 指示灯 / 色带条 |
| gold 金 | (0.80, 0.65, 0.20) | 撞针 / 金手指接口 |

## 与 node_id 对应表

| mesh_ref | node_id |
|---|---|
| assemblies/case.gltf | case |
| assemblies/print_head.gltf | print_head |
| assemblies/platen.gltf | platen |
| assemblies/ribbon_cartridge.gltf | ribbon_cartridge |
| assemblies/paper_feed.gltf | paper_feed |
| assemblies/pcb.gltf | pcb |

## 制作口径

- **低模**：程序化盒子几何，多材质分色表达部件，不做贴图、不做复杂曲面。
- **坐标**：模型原点在装配体原点，Y 向上、面朝 -Z（对齐低模口径）。
- **尺寸比例**：沿用 37 号预研卡「case / print_head / platen / ribbon_cartridge / paper_feed / pcb」6 件拆分与公开近似值（外壳约 410×130×250 mm 级），正式建模前需实测定值（无来源标「需核实」）。
- **识别件**：
  - **print_head 打印头识别件**：9/24 针撞针击打色带的点阵打印头，是「点阵打印机」一眼可辨的核心。
- **接口红线**：Apple II 原版无原生打印机接口，需经 SSC 串行卡或并行接口卡挂接——属**清单级登记**：本包只登记接口名称与挂接关系，不产扩展卡、不新建接口节点、不落地引脚定义/电气参数/协议文档（无来源一律标 [需核实]）。
- **纯输出外设**：本设备无固件、无存储介质、输出落在纸面；`runtime.emulator=none`、`runtime.media_hint=none`、`runtime.output_sinks=[]`（空数组）均显式写入 meta。
- **校验**：6 件 gltf JSON 解析 + base64 解码字节数 == byteLength 全 OK；顶点数 112–128（>100 且 <4000）；baseColorFactor 全部 0–1。
