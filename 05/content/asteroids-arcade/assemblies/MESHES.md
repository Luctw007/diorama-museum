# MESHES.md — 网格清单与制作口径（低模样板）

> TASK-335-C：`asteroids-arcade` 街机框体低模样板 8 件 gltf（程序化盒子几何，多材质分色，baseColorFactor 纯色无贴图）。
> 节点名 = node_id（R-090 契约）；本包已建 meta.json / annotations / THIRD_PARTY / 百科（完整产包）。

## 网格清单（低模）

| 文件 | 节点名 | 顶点数 | 三角面数 | 材质数 | 内容 |
|---|---|---|---|---|---|
| cabinet.gltf | cabinet | 120 | 180 | 3 | 框体：黑色立式机箱主体 + 侧板 + 顶盖 + 灯箱 + 前面板 + 底台 + 内部 |
| control_panel.gltf | control_panel | 104 | 156 | 5 | 控制面板：黑色面板 + 顶盖 + 前缘 + 键位 + PCB + IC + 侧板 |
| coin_door.gltf | coin_door | 104 | 156 | 5 | 投币门：黑色投币门 + 投币口 + 指示灯 + 侧框 + 内部 + PCB + IC + 门扣 |
| vector_display.gltf | vector_display | 112 | 168 | 6 | 矢量显示器：屏幕玻璃 + 黑色显像管主体 + 面板 + 颈管 + PCB + IC + 侧框 |
| buttons.gltf | buttons | 136 | 204 | 6 | 五键控台：白色按键×3 + 红色开火键 + 键座 + 面板 + PCB + IC |
| button.gltf | button | 104 | 156 | 6 | 单键：白色键帽 + 按键座 + 金属轴 + 面板 + PCB + IC + 触点 |
| mainboard.gltf | mainboard | 104 | 156 | 4 | 主板：绿色 PCB + 芯片×9 + 接口 + 面板 |
| speaker.gltf | speaker | 104 | 156 | 5 | 扬声器：扬声器主体 + 金属后壳 + 网罩 + 磁芯 + PCB + 面板 |

> 面数 = 顶点数 × 1.5。均 >100 顶点、<4000 顶点，保持低模口径。

## 材质清单（baseColorFactor，无贴图、无外部文件）

| 材质 | baseColorFactor | 用途 |
|---|---|---|
| body 黑 | (0.05, 0.05, 0.06) | 框体机箱主体 / 侧板 / 底台 |
| panel 深灰 | (0.25, 0.25, 0.28) | 控制面板 / 投币门 / 前面板 / 侧板 |
| glass 屏幕玻璃 | (0.04, 0.04, 0.05) | 矢量显示器屏幕玻璃（关机态） |
| black 黑 | (0.05, 0.05, 0.06) | 灯箱 / 前门 / 侧框 / 网罩 / 底座 |
| pcb 绿 | (0.08, 0.25, 0.12) | 主板 / 内部电路板 |
| chip 芯片黑 | (0.05, 0.05, 0.05) | 芯片 / IC / 磁芯 |
| psu 金属银灰 | (0.60, 0.62, 0.65) | 金属轴 / 后壳 / 内部机构 |
| white 白 | (0.92, 0.92, 0.94) | 键帽 / 按键位 |
| marquee 灯箱 | (0.08, 0.08, 0.12) | 顶部灯箱（标题招牌，黑色近似） |
| red 红 | (0.65, 0.08, 0.08) | 开火键 / 标志性操作件 |

## 与 node_id 对应表

| mesh_ref | node_id |
|---|---|
| assemblies/cabinet.gltf | cabinet |
| assemblies/control_panel.gltf | control_panel |
| assemblies/coin_door.gltf | coin_door |
| assemblies/vector_display.gltf | vector_display |
| assemblies/buttons.gltf | buttons |
| assemblies/button.gltf | button |
| assemblies/mainboard.gltf | mainboard |
| assemblies/speaker.gltf | speaker |

## 制作口径

- **低模**：程序化盒子几何，多材质分色表达部件，不做贴图、不做复杂曲面。
- **坐标**：模型原点在装配体原点，Y 向上、面朝 -Z（对齐 205-A CRT 低模口径）。
- **尺寸比例**：Asteroids 框体公开近似尺寸，正式建模前需实测定值（无来源标「需核实」）。
- **识别件**：
  - **vector_display 矢量显示器识别件（重点）**：黑白 X-Y 向量显示（非光栅 CRT），是 Asteroids 区别于光栅 CRT 框体的首要识别件，可作「矢量线框点亮」示意。
  - **buttons 五键控台识别件**：五键（左转/右转/推进/开火/超空间）替代摇杆控制飞船，是 Asteroids 框体区别于摇杆框体的标志性操作件，可作按压示意。
  - **coin_door 投币门识别件**：投币门可开合，投币文化是街机厅的仪式感来源，对应「投币开合动画」。
  - **button 开火键识别件**：开火（fire）击碎小行星与飞碟，可作「按压/连发」示意。
- **街机 ROM/BIOS 红线（FR-E3）**：Asteroids 基板 ROM 不入库、不下载，本包仅低模网格 + 原创文案，不含 ROM/BIOS/贴图，不下载任何版权材料。
- **校验**：8 件 gltf JSON 解析 + base64 解码字节数 == byteLength 全 OK；顶点数 104–136（>100 且 <4000）；baseColorFactor 全部 0–1。
