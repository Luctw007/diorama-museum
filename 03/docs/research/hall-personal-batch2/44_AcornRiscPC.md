# 44 — Acorn Risc PC 研究卡

> 03 线 TASK-333-B 交付。第六批 B 档第 10 台（个人机厅）研究卡，证据编号 S275–S276。体例对齐 hall-personal-batch2 研究卡（七节）。史实标「需核实」（百科需补），模拟器无候选标 none 静态。

## 一、史实

**Acorn Risc PC** 是 Acorn Computers 于 1994 年推出的个人计算机，是 Acorn Archimedes 的**后继**，也是 **ARM 架构桌面机的重要里程碑**。它采用 ARM6 处理器、运行 RISC OS，支持可扩展的「切片」（slice）机箱设计，是 ARM 处理器在桌面/嵌入式领域持续演进的一个节点。Risc PC 见证了 ARM 架构从 Acorn 的专属走向全球授权（后成为手机/嵌入式霸主）的历史，是「ARM 的源头」这一叙事的桌面机代表。

| 项 | 值 | 来源 |
|---|---|---|
| 发布 | 1994 年 | [S275] |
| 制造商 | Acorn Computers | [S275] |
| 处理器 | ARM6 | [S275] |
| 定位 | ARM 架构桌面机里程碑，Archimedes 后继 | [S275] |

**叙事锚点**：①「ARM 的桌面机」——Risc PC 是 ARM 架构桌面代表；②「Archimedes 后继」——Acorn RISC 线的延续；③「RISC OS」——精简操作系统；④「ARM 的源头」——从 Acorn 走向全球授权。

## 二、尺寸依据（标「需核实」）

- 机箱：可扩展「切片」机箱，约 0.4 m 高（「需核实」）。
- 显示器/外设：外接（「需核实」）。

## 三、部件分解草图清单

```
acorn_risc_pc（整机系统）
├── 机箱（chassis，切片式可扩展）
├── 主板（motherboard，ARM6）
├── 扩展切片（slices）
├── 硬盘（hdd）
└── 显示器（display，外接）
```

## 四、L1-L3 拆解要点

- **L1（外观层）**：切片机箱——静态呈现「ARM 桌面机」样貌。
- **L2（结构层）**：ARM6、扩展切片——拆解展示「RISC 桌面机」。
- **L3（元件层）**：ARM RISC、RISC OS——原理讲解用。

## 五、模拟器行

**无成熟模拟器（emulator="none"）**。Acorn Risc PC 无广泛可用的开源模拟器，演示走「静态 + ARM RISC 原理动画」。

## 六、出处清单

| 编号 | 来源 | 类型 | URL | 许可 |
|---|---|---|---|---|
| S275 | Wikipedia — Risc PC | 网页 | https://en.wikipedia.org/wiki/Risc_PC | CC（BY-SA） |
| S276 | Wikipedia — ARM architecture | 网页 | https://en.wikipedia.org/wiki/ARM_architecture | CC（BY-SA） |

## 七、展呈叙事建议（三行）

1. **ARM 的桌面机**：用 Risc PC 讲 ARM 架构的桌面代表。
2. **Archimedes 后继**：用 Acorn RISC 线讲 ARM 的延续。
3. **ARM 的源头**：把 Risc PC 与 ARM 全球授权连成叙事。

---

> 本卡供后续设备包取用；尺寸、参数均已标「需核实」或来源标注（百科需补）。
