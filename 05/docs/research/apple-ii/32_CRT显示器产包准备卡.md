# 32 · Apple II CRT 显示器产包准备卡（纯准备，不产包）

> 任务 TASK-330-F（05 线）· 完成日期：2026-11-28。
> 性质：**纯准备卡**——本卡只产出 Apple II CRT 显示器的**产包字段清单 + assemblies 拆分方案 + 接口红线 + 需核实清单 + 目录条目回填方案**，供后续完整产包备料；**本卡不做产包、不改目录 jsonl、不改 meta.json、不建模、不下载任何 ROM/BIOS/二进制/贴图。**
> 口径：本卡为**显示外设（输出端设备）**，`runtime.output_sinks` 只有一路视频投放 `crt_display`（无 audio）；`runtime.media_hint = none` 显式说明「无存储介质」；接口/信号参数无来源一律标 `[需核实]`。

---

## 一、产包字段清单（逐件口径）

### 1. meta 字段

| 字段 | 建议值 | 口径说明 |
|---|---|---|
| meta.id | `crt-monitor` | **定稿**，与目录 P-MO-000001 回填 device_id 一致，不臆造 id |
| meta.name.zh | CRT 显示器 | 对齐目录条目 name，英文可作 `CRT Monitor` |
| meta.era | 1976 | 对齐目录 `P-MO-000001「CRT 显示器」` era=1976，整数无需化 |
| meta.manufacturer | 多家厂商 | 对齐目录条目「多家厂商」（origin=美国/日本），具体厂商 [需核实] |
| meta.category | `display` | **输出端**，schema 为自由字符串；显示器归「输出/显示」品类，非输入设备 |
| meta.spec_version / version | 0.2 / 1.0.0 | 沿用仓内现有 device_spec 体例 |

### 2. runtime 字段

| 字段 | 建议值 | 口径说明 |
|---|---|---|
| runtime.emulator | `none` | 纯显示外设，无固件/无模拟器概念，保守取 none |
| runtime.media_hint | `none` | **无存储介质**：显示器不携带任何 ROM/卡带/磁盘/磁带/光盘介质，显式说明（与 Apple II 主机 `media_hint=floppy` 无涉，本设备不新增/不修改任何 media_hint） |
| runtime.bios_required | `false` | 无 BIOS/固件，显式说明 |
| runtime.output_sinks | 单视频 `crt_display`（无 audio） | **只输出视频，无声音**：仅一路视频投放，surface=`crt_display`、type=`video`、format=`rgba8`；**不设 audio 投放**（无扬声器/无伴音） |
| runtime.input_map | 控制旋钮动作 | power / brightness / contrast 等旋钮动作，键名须匹配 `^KEY_[A-Z0-9_]+$` |

> **字段口径关键点**：Apple II CRT 显示器是**输出端显示设备**，无固件、无存储介质、只输出视频不输出声音。`runtime.emulator=none`、`runtime.media_hint=none`、`runtime.output_sinks` 仅单视频 `crt_display`（无 audio）三者均须在产包 meta 中显式写入并附说明，避免误判为「缺省漏填」。

### output_sinks 示例（单视频，无 audio）

```json
"output_sinks": [
  {
    "id": "crt_display_0",
    "surface": "crt_display",
    "type": "video",
    "format": "rgba8"
  }
]
```

### input_map 示例（旋钮动作，键名 ^KEY_[A-Z0-9_]+$）

```json
"input_map": {
  "power":     { "map": "keyboard", "key": "KEY_P" },
  "brightness": { "map": "keyboard", "key": "KEY_B" },
  "contrast":  { "map": "keyboard", "key": "KEY_C" }
}
```

> 旋钮动作键值一律取自 `^KEY_[A-Z0-9_]+$`（如 KEY_P / KEY_B / KEY_C / KEY_UP / KEY_DOWN）；若需水平尺寸/垂直保持等旋钮，键名沿用同正则，具体动作清单产包时与 02 线建模规范对齐。

---

## 二、assemblies 拆分建议（5 件对齐预研卡）

| # | node_id | 名称 | 说明 |
|---|---|---|---|
| 1 | tube | 显像管 | 阴极射线显像管（锥形玻璃管 + 前屏面），显示器核心显示件，纯色无贴图 |
| 2 | bezel | 前边框 | 包覆显像管前缘的塑料前框，开有屏幕窗口，纯色无贴图 |
| 3 | chassis | 机箱 | 显示器后部金属/塑料壳体，容纳显像管尾颈与内部电路，主体承重件 |
| 4 | control_panel | 控制面板 | 前框下方或侧面的旋钮/按键区，含亮度/对比度等旋钮 |
| 5 | base | 底座 | 支撑整机的底部支架/脚垫，含俯仰调节 |

> 拆分说明：assemblies 5 件**对齐 30 号预研卡「tube / bezel / chassis / control_panel / base」**，**节点名 = node_id**（建议命名，落定须与 02 线建模规范对齐）；全部为**纯色无贴图、只用 baseColorFactor**，单网格顶点 **100–4000**（沿用低模样板口径）。本卡不登记目录 id、不产出 gltf、不改 meta.json 的 assemblies。

---

## 三、接口红线

- **接口**：CRT 显示器经 Apple II 主板的 **`video_connector`**（RCA 视频输出座）接收 **RCA 复合视频（NTSC）** 信号——meta.json 已存在 `video_section`（合成 NTSC 复合视频）→ `video_connector`（RCA 视频输出座）链路，`runtime.output_sinks` 含 `crt_display`（外屏 CRT 投放）。
- **红线**：本卡对 `video_connector` 仅做**清单级引用**：只登记接口名称与接入关系，**不产包、不新建接口节点、不改 meta.json**；显示器线缆与 video_connector 的对接仅为建模示意，不落地为运行时接线资产。
- **无介质红线**：不下载、不入库 ROM/BIOS/二进制/贴图/固件；本设备本身无固件概念（`bios_required=false`、`media_hint=none`）。
- **无 audio 红线**：显示器不产生声音输出，`output_sinks` 不设 audio 投放。

---

## 四、需核实清单

| 项 | 内容 | 状态 |
|---|---|---|
| 尺寸 | 显像管对角（约 12–14 英寸）、外壳三围、底座尺寸 | [需核实] |
| 配色 | tube/bezel/chassis/control_panel/base 各件 baseColorFactor 及材质（塑料/金属/玻璃） | [需核实] |
| 厂商 | 具体厂商型号（目录仅「多家厂商」，origin 美国/日本） | [需核实] |
| 接口信号 | video_connector（RCA/NTSC 复合视频）引脚/同步/电平/带宽参数 | [需核实]（仅清单级引用） |
| 旋钮动作 | 亮度/对比度/水平尺寸/垂直保持等旋钮的具体动作集与映射键 | [需核实] |
| 输出特性 | 单视频 `crt_display`、无 audio、无存储介质（确认 output_sinks 仅视频） | [需核实]（口径已按单视频锁定） |

---

## 五、目录方案（P-MO-000001 回填）

- **设备包 id**：`crt-monitor`（**定稿**，与目录回填一致）。
- **目录条目**：既有条目 **`P-MO-000001「CRT 显示器」`**（`家电影音与外设大类_目录_v2.jsonl` 中，name=CRT 显示器、aliases=[阴极射线管显示器]、manufacturer=多家厂商、origin=美国/日本、era=1976、taxonomy_path=["办公与计算外设","显示器","CRT"]、status=planned、device_id=null，实扫）。产包时**回填该条目**：`status → done`、`device_id → crt-monitor`，**无需新建条目、无需臆造 id**。
- 注意：本卡**不改该 jsonl**，仅登记「回填不新建」方案（**不落地**）。

---

> 红线自检：本卡纯准备，不新增/修改任何 gltf、meta.json、annotations、目录 jsonl；未下载 ROM/BIOS/二进制/贴图；未建模；接口/信号/尺寸/配色无来源一律标「需核实」；接口红线只做清单级引用；`media_hint=none`、`output_sinks` 单视频无 audio 均显式说明；assemblies 5 件节点名=node_id、纯色无贴图、顶点 100–4000。
