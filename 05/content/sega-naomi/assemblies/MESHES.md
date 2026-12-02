# MESHES.md — 网格清单与制作口径（低模样板）

> TASK-335-K：`sega-naomi`（Sega Naomi 基板）低模 7 件 gltf（程序化盒子几何，多材质分色，baseColorFactor 纯色无贴图）。
> 节点名 = node_id（R-090 契约）；产包轮次挂 meta.json / annotations 入链。

## 网格清单（低模）

| 文件 | 节点名 | 顶点数 | 三角面数 | 材质数 | 内容 |
|---|---|---|---|---|---|
| mainboard.gltf | mainboard | 136 | 204 | 6 | 主板：白色基板 + PCB 层 + 芯片×4 + 芯片座×3 + 侧板 + 金手指触点×2 + 指示灯 + 螺丝位×4 |
| cpu.gltf | cpu | 112 | 168 | 5 | 主 CPU：SH-4 处理器 BGA 封装 + 顶盖 + 基座 + 引脚×8 + PCB |
| graphics_chip.gltf | graphics_chip | 120 | 180 | 4 | 图形芯片：QFP 封装图形处理芯片 + 顶盖 + 基座 + 引脚×12 |
| sound_module.gltf | sound_module | 104 | 156 | 6 | 音源模块：音源 PCB + 音源芯片 + 子芯片×2 + 电容×2 + 金手指触点×3 + 标记 |
| rom_board.gltf | rom_board | 120 | 180 | 6 | ROM 板：ROM 承载板 + 芯片×6 + 扩展槽×2 + 金手指触点×2 + 标签 |
| super_cap.gltf | super_cap | 112 | 168 | 6 | 超级电容：电容主体 + 顶盖 + 底座 + 引脚×4 + 标签 + 固定件 |
| gdrom_drive.gltf | gdrom_drive | 120 | 180 | 6 | GD-ROM 光驱：驱动器壳体 + 托盘 + 转轴 + 激光头组件 + 指示灯 + 底板 |

> 面数 = 顶点数 × 1.5。均 >100 顶点、<4000 顶点，保持低模口径。

## 材质清单（baseColorFactor，无贴图、无外部文件）

| 材质 | baseColorFactor | 用途 |
|---|---|---|
| white 白壳体 | (0.88, 0.88, 0.90) | Naomi 主板 / GD-ROM 光驱壳体 |
| pcb 绿 PCB | (0.08, 0.25, 0.12) | 内部电路板层 |
| chip 芯片黑 | (0.05, 0.05, 0.05) | 芯片 / IC |
| black 黑 | (0.05, 0.05, 0.06) | 芯片座 / 托盘 / 螺丝位 |
| gold 金属金 | (0.80, 0.65, 0.20) | 引脚 / 金手指触点 |
| panel 深灰 | (0.25, 0.25, 0.28) | 顶盖 / 面板 / 标签 |
| psu 金属银 | (0.60, 0.62, 0.65) | 电容 / 散热件 |
| green 绿 | (0.15, 0.60, 0.30) | 指示灯 / 扩展槽 |

## 与 node_id 对应表

| mesh_ref | node_id |
|---|---|
| assemblies/mainboard.gltf | mainboard |
| assemblies/cpu.gltf | cpu |
| assemblies/graphics_chip.gltf | graphics_chip |
| assemblies/sound_module.gltf | sound_module |
| assemblies/rom_board.gltf | rom_board |
| assemblies/super_cap.gltf | super_cap |
| assemblies/gdrom_drive.gltf | gdrom_drive |

## 制作口径

- **低模**：程序化盒子几何，多材质分色表达部件，不做贴图、不做复杂曲面。
- **坐标**：模型原点在装配体原点，Y 向上、面朝 -Z（对齐 205-A CRT 低模口径）。
- **尺寸比例**：基板为通用街机基板尺寸公开近似值，正式建模前按 MAME 源码/基板文档复核（无来源标「需核实」）。
- **识别件**：
  - **cpu SH-4 CPU 识别件**：与 Dreamcast 同源的主 CPU，是 Naomi 的核心识别件。
  - **super_cap 超级电容识别件**：Naomi 相对 System 16 的新增件，维持电源断电时的短时供电。
  - **gdrom_drive GD-ROM 光驱识别件**：换游戏叙事锚点，是「换碟不停机」的物理载体。
- **街机 ROM/BIOS 红线（FR-E3）**：本包仅低模网格，不含 ROM/BIOS/贴图，不下载任何版权材料。
- **校验**：7 件 gltf JSON 解析 + base64 解码字节数 == byteLength 全 OK；顶点数 104–136（>100 且 <4000）；baseColorFactor 全部 0–1。
