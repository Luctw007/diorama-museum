# MESHES.md — 网格清单与制作口径（低模样板）

> TASK-340：`game-gear` 低模样板 6 件 gltf（程序化盒子几何，多材质分色，baseColorFactor 纯色无贴图）。
> 节点名 = node_id（R-090 契约）；本包网格由 `gen_gltf.py` 程序化生成，随包交付。

## 网格清单（低模）

| 文件 | 节点名 | 顶点数 | 三角面数 | 材质数 | 内容 |
|---|---|---|---|---|---|
| case_front.gltf | case_front | 112 | 168 | 5 | 前壳：机身正面（黑色雾面塑料主体）+ 屏幕窗 + 十字键位 + 按键位 + 红色标识条 + 品牌文字区 + 侧沿 |
| case_back.gltf | case_back | 104 | 156 | 5 | 后壳：机身背面 + 电池仓盖 + 铭牌区 + 卡带仓 + 侧沿 |
| lcd_panel.gltf | lcd_panel | 104 | 156 | 6 | 液晶彩屏：彩色液晶屏玻璃 + 彩色显示层 + 背光板 + 外框 + 排线 PCB + 驱动芯片 |
| d_pad.gltf | d_pad | 104 | 156 | 5 | 十字键：十字方向键帽 + 键座 + PCB + 微动开关 |
| buttons.gltf | buttons | 104 | 156 | 6 | 按键：1/2 双动作键 + Start 键 + 键座 + PCB + 微动开关 + 红色标识 |
| cartridge_slot.gltf | cartridge_slot | 112 | 168 | 5 | 卡带槽：GG 卡带槽主体 + 槽口 + 触点×8 + PCB + 芯片 |

> 面数 = 顶点数 × 1.5。均 >100 顶点、<4000 顶点，保持低模口径。

## 材质清单（baseColorFactor，无贴图、无外部文件）

| 材质 | baseColorFactor | 用途 |
|---|---|---|
| body 黑 | (0.10, 0.10, 0.12) | Game Gear 黑色雾面塑料主体 |
| panel 深灰 | (0.25, 0.25, 0.28) | 面板 / 键座 / 支架 |
| screen 屏幕黑 | (0.02, 0.02, 0.03) | 液晶彩屏玻璃（关机态） |
| black 黑 | (0.05, 0.05, 0.06) | 槽口 / 凹位 / 边框 |
| pcb 绿 PCB | (0.08, 0.25, 0.12) | 内部电路板 |
| chip 芯片黑 | (0.05, 0.05, 0.05) | IC / 微动开关 |
| psu 金属银灰 | (0.60, 0.62, 0.65) | 触点 / 金属件 |
| btn 深灰 | (0.20, 0.20, 0.22) | 十字键 / 1/2/Start 键 |
| red 红 | (0.70, 0.10, 0.10) | 标识条 / 装饰 |
| white 白 | (0.90, 0.90, 0.90) | 品牌文字区 / 铭牌 |
| gold 金 | (0.80, 0.65, 0.20) | 卡带槽触点 |

## 与 node_id 对应表

| mesh_ref | node_id |
|---|---|
| assemblies/case_front.gltf | case_front |
| assemblies/case_back.gltf | case_back |
| assemblies/lcd_panel.gltf | lcd_panel |
| assemblies/d_pad.gltf | d_pad |
| assemblies/buttons.gltf | buttons |
| assemblies/cartridge_slot.gltf | cartridge_slot |

## 制作口径

- **低模**：程序化盒子几何，多材质分色表达部件，不做贴图、不做复杂曲面。
- **坐标**：模型原点在装配体原点，Y 向上、面朝 -Z（对齐 205-A CRT 低模口径）。
- **尺寸比例**：沿用 `39_GameGear掌机低模样板预研卡.md`（约 210×38×113 mm 公开近似值，屏幕 3.2 英寸约 65×49 mm，均标 [需核实]），正式建模前需实测定值。
- **识别件**：
  - **彩色液晶屏（带背光）识别件**：`lcd_panel` 背光彩色液晶屏是 Game Gear 相较无背光绿屏掌机的标志性识别特征。
  - **十字键 + 双动作键 + Start 识别件**：`d_pad`（十字键）、`buttons`（1/2/Start）为可按压识别件，**按键按压动画**以这两件 node 为按压轴实现。
  - **卡带槽识别件**：`cartridge_slot` 卡带槽为可插拔识别件，**卡带插拔动画**以该 node 为插拔轴实现。
- **Game Gear 卡带 FR-E3 红线**：本包仅低模网格，不含卡带镜像 / BIOS / 贴图，不下载任何版权材料；GG 卡带（FR-E3）仅清单级引用。
- **校验**：6 件 gltf JSON 解析 + base64 解码字节数 == byteLength 全 OK；顶点数 104–112（>100 且 <4000）；baseColorFactor 全部 0–1；无 textures 引用。
