# MESHES.md — 网格清单与制作口径（低模样板）

> TASK-335-I：`cps2`（Capcom CPS-2 基板）低模 5 件 gltf（程序化盒子几何，多材质分色，baseColorFactor 纯色无贴图）。
> 节点名 = node_id（R-090 契约）；产包轮次挂 meta.json / annotations 入链。

## 网格清单（低模）

| 文件 | 节点名 | 顶点数 | 三角面数 | 材质数 | 内容 |
|---|---|---|---|---|---|
| mainboard.gltf | mainboard | 128 | 192 | 6 | 主板：蓝色基板 + PCB 层 + 芯片×3 + 芯片座×3 + 侧板 + 金手指触点×2 + 螺丝位×4 |
| cpu.gltf | cpu | 104 | 156 | 5 | 主 CPU：68000 处理器 DIP 封装 + 顶盖 + 基座 + 引脚×8 + PCB |
| graphics_chip.gltf | graphics_chip | 120 | 180 | 4 | 图形芯片：QFP 封装图形处理芯片 + 顶盖 + 基座 + 引脚×12 |
| qsound_board.gltf | qsound_board | 120 | 180 | 6 | QSound 音源子板：音源 PCB + DSP 芯片 + 子芯片×2 + 金手指触点×4 + 电容×2 |
| rom_board.gltf | rom_board | 112 | 168 | 6 | ROM 板：黑色插槽板 + ROM 芯片×6 + 盖板 + 金手指触点×3 + 标签 |

> 面数 = 顶点数 × 1.5。均 >100 顶点、<4000 顶点，保持低模口径。

## 材质清单（baseColorFactor，无贴图、无外部文件）

| 材质 | baseColorFactor | 用途 |
|---|---|---|
| blue 蓝 PCB | (0.15, 0.30, 0.60) | CPS-2 主板 / ROM 板盖板（蓝色基板特征） |
| pcb 绿 PCB | (0.08, 0.25, 0.12) | 内部电路板层 |
| chip 芯片黑 | (0.05, 0.05, 0.05) | 芯片 / IC |
| black 黑 | (0.05, 0.05, 0.06) | 芯片座 / 插槽板 / 螺丝位 |
| gold 金属金 | (0.80, 0.65, 0.20) | 引脚 / 金手指触点 |
| panel 深灰 | (0.25, 0.25, 0.28) | 顶盖 / 面板 / 侧板 |
| psu 金属银 | (0.60, 0.62, 0.65) | 电容 / 散热件 |
| white 白 | (0.90, 0.90, 0.90) | ROM 板标签 |

## 与 node_id 对应表

| mesh_ref | node_id |
|---|---|
| assemblies/mainboard.gltf | mainboard |
| assemblies/cpu.gltf | cpu |
| assemblies/graphics_chip.gltf | graphics_chip |
| assemblies/qsound_board.gltf | qsound_board |
| assemblies/rom_board.gltf | rom_board |

## 制作口径

- **低模**：程序化盒子几何，多材质分色表达部件，不做贴图、不做复杂曲面。
- **坐标**：模型原点在装配体原点，Y 向上、面朝 -Z（对齐 205-A CRT 低模口径）。
- **尺寸比例**：基板为通用街机基板尺寸公开近似值，正式建模前按 MAME 源码/基板文档复核（无来源标「需核实」）。
- **识别件**：
  - **qsound_board QSound 音源子板识别件**：承载 QSound DSP 固件的子板，是 CPS-2 相对 CPS-1 的核心差异件。
  - **rom_board ROM 板插拔识别件**：ROM 板可插拔，是街机「换卡不停机」叙事的物理锚点。
- **街机 ROM/BIOS 红线（FR-E3）**：本包仅低模网格，不含 ROM/BIOS/贴图，不下载任何版权材料。
- **校验**：5 件 gltf JSON 解析 + base64 解码字节数 == byteLength 全 OK；顶点数 104–128（>100 且 <4000）；baseColorFactor 全部 0–1。
