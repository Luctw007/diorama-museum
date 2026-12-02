# 40 — Apple II Plus 研究卡

> 03 线 TASK-333-A 交付。第六批 A 档第 10 台（个人机厅）研究卡，证据编号 S251–S252。体例对齐 hall-personal-batch2 研究卡（七节）。史实标「需核实」，模拟器 MAME（需核实）。

## 一、史实

**Apple II Plus** 是 Apple 于 1979 年推出的家用计算机，是 Apple II 的**升级版**，也是 Apple II 系列走向教育普及的关键机型。它改进了 ROM（内置 Applesoft BASIC，取代 Integer BASIC）、扩展内存支持（可至 48KB），配合 VisiCalc 等杀手级应用，让 Apple II Plus 成为学校与家庭的主力。Apple II Plus 是「个人电脑走进教育」这一叙事的代表，也是 Apple 从车库公司走向上市成功的核心产品线。

| 项 | 值 | 来源 |
|---|---|---|
| 发布 | 1979 年 | [S251] |
| 制造商 | Apple | [S251] |
| ROM | Applesoft BASIC | [S251] |
| 定位 | Apple II 升级版，教育普及主力 | [S251] |

**叙事锚点**：①「Apple II 的升级」——Plus 是 Apple II 教育普及型；②「Applesoft BASIC」——取代 Integer BASIC；③「VisiCalc 时代」——杀手级应用推动普及；④「教育主力」——走进学校与家庭。

## 二、尺寸依据（标「需核实」）

- 机箱：键盘一体机，约 0.45 m 宽（「需核实」）。
- 显示器/软驱：外接（「需核实」）。

## 三、部件分解草图清单

```
apple_ii_plus（整机系统）
├── 键盘一体机箱（chassis）
├── 主板（motherboard，6502 + Applesoft ROM）
├── 软驱（floppy，Disk II）
├── 显示器（display，外接）
└── 电源（power）
```

## 四、L1-L3 拆解要点

- **L1（外观层）**：键盘一体机——静态呈现「1970 年代末家用机」样貌。
- **L2（结构层）**：6502、Applesoft ROM——拆解展示「Apple II 内部」。
- **L3（元件层）**：6502、Applesoft BASIC、软驱——原理讲解用。

## 五、模拟器行

**候选：MAME（许可与完备度需核实）**。MAME 有 Apple II 系列驱动，许可与完备度「需核实」，系统 ROM 受版权保护不入库。演示走「静态 + 6502 原理动画」。

## 六、出处清单

| 编号 | 来源 | 类型 | URL | 许可 |
|---|---|---|---|---|
| S251 | Wikipedia — Apple II Plus | 网页 | https://en.wikipedia.org/wiki/Apple_II_Plus | CC（BY-SA） |
| S252 | Wikipedia — Apple II | 网页 | https://en.wikipedia.org/wiki/Apple_II | CC（BY-SA） |

## 七、展呈叙事建议（三行）

1. **Apple II 的升级**：用 Plus 讲 Apple II 教育普及。
2. **Applesoft BASIC**：用 BASIC 讲家用机的编程启蒙。
3. **VisiCalc 时代**：用 VisiCalc 讲杀手级应用的推动力。

---

> 本卡供后续设备包取用；尺寸、模拟器许可、参数均已标「需核实」或来源标注。
