# MESHES.md — 网格清单与制作口径（低模样板）

> TASK-340：`game-and-watch` 低模样板 6 件 gltf（程序化盒子几何，多材质分色，baseColorFactor 纯色无贴图）。
> 节点名 = node_id（R-090 契约）；本包网格由 `gen_gltf.py` 程序化生成，随包交付。

## 网格清单（低模）

| 文件 | 节点名 | 顶点数 | 三角面数 | 材质数 | 内容 |
|---|---|---|---|---|---|
| case_front.gltf | case_front | 112 | 168 | 5 | 前壳：翻盖外壳正面（金褐塑料主体）+ 顶部翻盖铰链条 + 红色前面板 + 屏幕窗凹区 + 左右按键位 + 前缘装饰条 + 翻盖外沿 |
| case_back.gltf | case_back | 104 | 156 | 6 | 后壳：翻盖外壳背面 + 背面板 + 电池仓凹位 + 铭牌区 + 铰链轴 + 侧沿 |
| lcd_panel.gltf | lcd_panel | 112 | 168 | 5 | 段码屏：单色段式液晶屏玻璃 + 反射层 + 段码数字位×5 + 外框 + 排线 PCB + 驱动芯片 |
| buttons.gltf | buttons | 104 | 156 | 5 | 按键：左右动作软胶按键 + 中央按键 + 键座 + PCB + 导电垫 |
| pcb.gltf | pcb | 104 | 156 | 5 | 主板：PCB 板 + 主控芯片 + 周边芯片 + 触点 + 排线 |
| battery_compartment.gltf | battery_compartment | 112 | 168 | 4 | 电池仓：电池仓体 + 仓盖 + 纽扣电池触点×4 + 电池槽 |

> 面数 = 顶点数 × 1.5。均 >100 顶点、<4000 顶点，保持低模口径。

## 材质清单（baseColorFactor，无贴图、无外部文件）

| 材质 | baseColorFactor | 用途 |
|---|---|---|
| body 金褐 | (0.72, 0.55, 0.25) | Game & Watch 金褐塑料主体 / 铰链条 |
| panel 深灰 | (0.25, 0.25, 0.28) | 面板 / 支架 / 盖板 / 键座 |
| screen 屏幕黑 | (0.02, 0.02, 0.03) | 段式液晶屏玻璃（关机态） |
| black 黑 | (0.05, 0.05, 0.06) | 插口 / 凹位 / 卡扣 |
| pcb 绿 PCB | (0.08, 0.25, 0.12) | 内部电路板 |
| chip 芯片黑 | (0.05, 0.05, 0.05) | IC / 主控芯片 / 导电垫 |
| psu 金属银灰 | (0.60, 0.62, 0.65) | 电池触点 / 金属件 |
| btn 深棕 | (0.45, 0.30, 0.15) | 左右软胶按键 |
| red 红 | (0.55, 0.15, 0.15) | 前面板装饰 |
| white 米白 | (0.90, 0.88, 0.80) | 铭牌 / 标识区 |
| gold 金 | (0.80, 0.65, 0.20) | 触点 / 金属装饰 |

## 与 node_id 对应表

| mesh_ref | node_id |
|---|---|
| assemblies/case_front.gltf | case_front |
| assemblies/case_back.gltf | case_back |
| assemblies/lcd_panel.gltf | lcd_panel |
| assemblies/buttons.gltf | buttons |
| assemblies/pcb.gltf | pcb |
| assemblies/battery_compartment.gltf | battery_compartment |

## 制作口径

- **低模**：程序化盒子几何，多材质分色表达部件，不做贴图、不做复杂曲面。
- **坐标**：模型原点在装配体原点，Y 向上、面朝 -Z（对齐 205-A CRT 低模口径）。
- **尺寸比例**：沿用 `37_GameWatch掌机低模样板预研卡.md`（约 98×60 mm 公开近似值，段码屏约 45×30 mm，均标 [需核实]），正式建模前需实测定值。
- **识别件**：
  - **翻盖外壳（clamshell）识别件**：`case_front`/`case_back` 翻盖折叠是 Game & Watch 相较普通掌机的标志性识别特征，**翻盖开合动画**以这两件 node 为轴实现。
  - **单色段式液晶屏识别件**：`lcd_panel` 段码 LCD 预制固定图形（非点阵），是「像不像 G&W」的核心。
  - **左右按键识别件**：`buttons` 左右动作软胶按键为可按压识别件，**按键按压动画**以该 node 为按压轴实现。
- **Game & Watch 内置固化 ROM 红线**：本包仅低模网格，不含内置固化 ROM / BIOS / 贴图，不下载任何版权材料；内置固化 ROM 仅清单级引用。
- **校验**：6 件 gltf JSON 解析 + base64 解码字节数 == byteLength 全 OK；顶点数 104–112（>100 且 <4000）；baseColorFactor 全部 0–1；无 textures 引用。
