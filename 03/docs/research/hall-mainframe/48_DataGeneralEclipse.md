# 48 — Data General Eclipse 研究卡

> 03 线 TASK-333-A 交付。第六批 A 档第 8 台（小型机厅）研究卡，证据编号 S247–S248。体例对齐 hall-mainframe 研究卡（七节）。史实标「需核实」，模拟器 SIMH（MIT-style）。

## 一、史实

**Data General Eclipse** 是 Data General 于 1974 年推出的 16 位小型机，是 Nova 系列的**后继**，也是 Data General 挑战 DEC PDP-11 的主力机型。它支持字符/字节寻址、多道程序，性能与灵活性较 Nova 大幅提升，广泛用于工业控制、实验室与商业计算。Eclipse 及其后续（MV 系列）延续了 Data General「小型机挑战者」的地位，是 1970 年代小型机市场竞争（尤其与 DEC）的重要样本。

| 项 | 值 | 来源 |
|---|---|---|
| 发布 | 1974 年 | [S247] |
| 制造商 | Data General | [S247] |
| 字长 | 16 位 | [S247] |
| 定位 | Nova 后继，挑战 PDP-11 | [S247] |

**叙事锚点**：①「Nova 的后继」——Eclipse 是 Nova 系列的延续；②「挑战 PDP-11」——与 DEC 竞争；③「小型机战国」——1970 年代小型机市场竞争；④「Data General 的传奇」——从 Nova 到 MV 的挑战者故事。

## 二、尺寸依据（标「需核实」）

- 主机柜：约 1.7 m 高（「需核实」）。
- 终端/外设：外接（「需核实」）。

## 三、部件分解草图清单

```
dg_eclipse（整机系统）
├── 主机柜（cpu，16 位处理器）
├── 磁芯存储（core_memory）
├── 终端（terminal）
├── 磁盘（disk）
└── 电源（power）
```

## 四、L1-L3 拆解要点

- **L1（外观层）**：主机柜 + 终端——静态呈现「1970 年代小型机」样貌。
- **L2（结构层）**：16 位处理器、磁芯——拆解展示「小型机内部」。
- **L3（元件层）**：16 位运算、多道程序、磁芯存储——原理讲解用。

## 五、模拟器行

**SIMH（候选，MIT-style，需核实）**。SIMH 有 Data General Nova/Eclipse 模拟器，许可 MIT-style，但对 Eclipse 具体支持程度需核实。演示走「静态 + 16 位小型机原理动画」。

## 六、出处清单

| 编号 | 来源 | 类型 | URL | 许可 |
|---|---|---|---|---|
| S247 | Wikipedia — Data General Eclipse | 网页 | https://en.wikipedia.org/wiki/Data_General_Eclipse | CC（BY-SA） |
| S248 | Wikipedia — Data General | 网页 | https://en.wikipedia.org/wiki/Data_General | CC（BY-SA） |

## 七、展呈叙事建议（三行）

1. **Nova 的后继**：用 Eclipse 讲 Nova 系列的延续。
2. **挑战 PDP-11**：用与 DEC 竞争讲 1970 年代小型机战国。
3. **Data General 的传奇**：把 Nova→Eclipse→MV 连成挑战者故事。

---

> 本卡供后续设备包取用；尺寸、SIMH 支持程度、参数均已标「需核实」或来源标注。
