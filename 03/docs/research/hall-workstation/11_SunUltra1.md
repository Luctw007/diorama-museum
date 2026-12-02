# 11 — Sun Ultra 1 研究卡

> 03 线 TASK-333-B 交付。第六批 B 档第 8 台（工作站厅）研究卡，证据编号 S271–S272。体例对齐 hall-workstation 研究卡（七节）。史实标「需核实」（百科需补），模拟器 QEMU（需核实）。

## 一、史实

**Sun Ultra 1** 是 Sun Microsystems 于 1995 年推出的工作站，是 **UltraSPARC 64 位处理器时代的旗舰**。它采用首款 64 位 UltraSPARC 处理器，支持 64 位 Solaris 操作系统，标志着 Sun 从 32 位 SPARC 向 64 位 UltraSPARC 的跨越。Ultra 1 是 1990 年代中后期 Unix 工作站的主力，广泛用于工程计算、软件开发与 Web 服务器，是 Sun 在 Unix 工作站黄金时代后期的重要机型。

| 项 | 值 | 来源 |
|---|---|---|
| 发布 | 1995 年 | [S271] |
| 制造商 | Sun Microsystems | [S271] |
| 处理器 | UltraSPARC（64 位） | [S271] |
| 定位 | UltraSPARC 时代旗舰工作站 | [S271] |

**叙事锚点**：①「UltraSPARC 时代」——Sun 迈向 64 位；②「64 位 Solaris」——操作系统升级；③「Unix 工作站主力」——1990 年代中后期；④「Web 服务器」——互联网时代的角色。

## 二、尺寸依据（标「需核实」）

- 机箱：桌面/塔式，约 0.5 m 高（「需核实」）。
- 显示器/外设：外接（「需核实」）。

## 三、部件分解草图清单

```
sun_ultra1（整机系统）
├── 机箱（chassis，桌面/塔式）
├── 主板（motherboard，UltraSPARC + 内存）
├── 硬盘（hdd）
├── 显示器（display，外接）
└── 网络接口（network）
```

## 四、L1-L3 拆解要点

- **L1（外观层）**：塔式机箱——静态呈现「64 位 Unix 工作站」样貌。
- **L2（结构层）**：UltraSPARC、内存——拆解展示「64 位工作站」。
- **L3（元件层）**：64 位运算、UltraSPARC、Solaris——原理讲解用。

## 五、模拟器行

**候选：QEMU（许可与支持需核实）**。QEMU 对 SPARC/UltraSPARC 架构有部分模拟能力，许可与具体支持程度需核实。演示走「静态 + 64 位工作站原理动画」。

## 六、出处清单

| 编号 | 来源 | 类型 | URL | 许可 |
|---|---|---|---|---|
| S271 | Wikipedia — Sun Ultra series | 网页 | https://en.wikipedia.org/wiki/Sun_Ultra_series | CC（BY-SA） |
| S272 | Wikipedia — UltraSPARC | 网页 | https://en.wikipedia.org/wiki/UltraSPARC | CC（BY-SA） |

## 七、展呈叙事建议（三行）

1. **UltraSPARC 时代**：用 Sun Ultra 1 讲 Sun 迈向 64 位。
2. **Unix 工作站主力**：用 64 位 Solaris 讲 1990 年代工作站。
3. **Web 服务器**：把 Ultra 1 与互联网时代连成叙事。

---

> 本卡供后续设备包取用；尺寸、QEMU 支持程度、参数均已标「需核实」或来源标注（百科需补）。
