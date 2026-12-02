# TASK-335-J 完成报告 · Sega Naomi 基板产包准备卡 v1

> 任务 335-J（05 游戏机线）· 完成日期：2026-12-02。
> 执行账号：05 游戏机线；只改 `\\DESKTOP-2IDAL09\work\05\`，纯准备卡零联网。

## 一、任务号与名称

TASK-335-J，名称为「Sega Naomi 基板产包准备卡」。本任务属 05 游戏机线街机基板线的准备卡工作，目标是对目录条目 G-AC-000087（Sega Naomi 基板）完成实扫登记，梳理字段清单、拆分件与组件挂载、目录回填方案与红线，并处理 GD-ROM 媒体提示无枚举的降级代指，为后续产包任务提供依据。本卡只做准备登记，不落地产包，不新建目录条目，不回填 jsonl；本卡仅登记方案与字段口径，全部字段与数值均以实测结果为准、不臆造。

## 二、交付物路径

`\\DESKTOP-2IDAL09\work\05\repo\docs\research\arcade-10\SegaNaomi基板产包准备卡_v1.md`（7710 字节）

## 三、执行事实

以下参数与数字均为实测结果，逐项如实登记、不臆造。围绕标题命中、目录实扫、字段、拆分件、组件挂载、输出端口与模拟器候选七条主线展开：

- 五节标题命中：字段清单 / assemblies / components / 目录方案 / 红线。
- 目录条目 G-AC-000087 实扫登记：Sega、日本、1998、状态 planned。
- id=sega-naomi、era=1998、category=game-console（对齐 sega-system16）、media_hint=cd_rom（GD-ROM 无枚举降级代指、对齐 Dreamcast 先例显式标注）。
- assemblies 实测 7 件：mainboard 136、cpu 112、graphics_chip 120、sound_module 104、rom_board 120、super_cap 112、gdrom_drive 120；新增 super_cap + gdrom_drive 差异化，SH-4 识别件。
- components sh4_cpu / graphics_ic / sound_ic 挂 mainboard。
- output_sinks external_crt。
- MAME `naomi` / Demul 候选登记，标注 [需核实]。
- 目录回填方案仅登记、不落地。

## 四、验收结果

准备卡字节数 7710 达标；五节标题命中；G-AC-000087 实扫信息（Sega、日本、1998、planned）齐全；meta 字段与 media_hint=cd_rom 降级代指标注到位；assemblies 7 件与 components 挂载、output_sinks 均已登记；MAME / Demul 候选 [需核实] 标注到位。与任务书无漂移，全部验收项通过。

## 五、与任务书的漂移

对齐 335-J 任务书，无漂移。新增 super_cap 与 gdrom_drive 系差异化登记，SH-4 识别件显式标注；media_hint=cd_rom 为 GD-ROM 无枚举的降级代指，已对齐 Dreamcast 先例显式标注；目录回填方案仅登记不落地。

## 六、红线自检

纯文档零联网，未下载任何二进制/贴图；未改 jsonl；未动 01/02/03/04 线。
