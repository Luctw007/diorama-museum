# 第六批 A/B 档模拟器结论固化 v1

> 03 线 TASK-338-H 交付。把 22 台 A/B 档模拟器结论固化，供后续产包取用。只改 03 目录，不下载/不启动模拟器。

## 一、22 台逐台模拟器结论表

| 台名 | 模拟器口径 | 许可分档 | 需核实 |
|---|---|---|---|
| IBM 709 | SIMH | MIT-style | ✓ |
| IBM 7070 | 无候选，标 none 静态 | — | ✓ |
| UNIVAC LARC | 无候选，标 none 静态 | — | ✓ |
| RCA 501 | 无候选，标 none 静态 | — | ✓ |
| GE-645 | 无候选，标 none 静态 | — | ✓ |
| Honeywell 200 | 无候选，标 none 静态 | — | ✓ |
| PDP-7 | SIMH | MIT-style | ✓ |
| Data General Eclipse | SIMH | MIT-style | ✓ |
| HP 3000 | 无候选，标 none 静态 | — | ✓ |
| Apple II Plus | MAME | 需核实 | ✓ |
| Macintosh SE | Mini vMac | GPL（需核实） | ✓ |
| IBM PS/2 Model 30 | 86Box | GPLv2（已核实） | — |
| IBM 1620 | SIMH | MIT-style | ✓ |
| NCR 304 | 无候选，标 none 静态 | — | ✓ |
| ICL 2900 | 无候选，标 none 静态 | — | ✓ |
| Cray T3D | 无候选，标 none 静态 | — | ✓ |
| NEC SX-2 | 无候选，标 none 静态 | — | ✓ |
| Intel Paragon | 无候选，标 none 静态 | — | ✓ |
| SGI IRIS 4D | MAME/QEMU | 需核实 | ✓ |
| Sun Ultra 1 | QEMU | 需核实 | ✓ |
| Commodore Amiga 2000 | UAE/FS-UAE | GPLv2（已核实） | — |
| Acorn Risc PC | 无候选，标 none 静态 | — | ✓ |

## 二、许可分档

- **SIMH**：MIT-style（宽松），IBM 709/1620/PDP-7/Eclipse 具体支持程度需核实。
- **86Box**：GPLv2（已核实）；**UAE/FS-UAE**：GPLv2（已核实）。
- **MAME / Mini vMac / QEMU**：候选，许可与完备度需核实。
- **无候选 11 台**：标 `emulator="none"` 静态演示向。

## 三、固化声明

22 台模拟器结论固化完成，候选标「需核实」、无候选标 none 静态；**本卡不产包、不改 jsonl、不 allocate、不下载/不启动模拟器**。

## 四、固化依据补充

- **固化来源**：323-N 预筛（22 台逐台候选）+ 333-A/B 完成报告（模拟器行母本）+ 328-I 固化体例。
- **统计**：SIMH MIT-style 4 台（IBM 709/1620/PDP-7/Eclipse）、86Box GPLv2 1 台（PS/2 Model 30）、UAE/FS-UAE GPLv2 1 台（Amiga 2000）、MAME/Mini vMac/QEMU 需核实 4 台（Apple II Plus/Mac SE/IRIS 4D/Sun Ultra 1）、无候选 none 静态 12 台。
- **红线**：只固化结论不产包、不改 jsonl、不 allocate、不代定案；模拟器候选一律标「需核实」，不擅自引入新结论。

---

> 本卡只固化结论不产包、不改 jsonl、不 allocate、不下载/不启动模拟器；模拟器候选一律标「需核实」。
