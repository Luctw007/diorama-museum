# TASK-335-H 完成报告 · CPS-2 基板产包准备卡 v1

> 任务 335-H（05 游戏机线）· 完成日期：2026-12-02。
> 执行账号：05 游戏机线；只改 `\\DESKTOP-2IDAL09\work\05\`，纯准备卡零联网。

## 一、任务号与名称

TASK-335-H，名称为「CPS-2 基板产包准备卡」。本任务属 05 游戏机线街机基板线的准备卡工作，目标是对目录条目 G-AC-000078（CPS-2 基板）完成实扫登记，梳理字段清单、拆分件与组件挂载、目录回填方案与红线，为后续产包任务 335-I 提供依据。本卡只做准备登记，不落地产包，重点为 CPS-2 基板确定字段、拆分件与组件挂载方案。本卡仅登记方案与字段口径，全部字段与数值均以实测结果为准、不臆造。

## 二、交付物路径

`\\DESKTOP-2IDAL09\work\05\repo\docs\research\arcade-10\CPS-2基板产包准备卡_v1.md`（6895 字节）

## 三、执行事实

以下参数与数字均为实测结果，逐项如实登记、不臆造。围绕标题命中、目录实扫、字段、拆分件、组件挂载、输出端口与模拟器候选七条主线展开：

- 五节标题命中：字段清单 / assemblies / components / 目录方案 / 红线。
- 目录条目 G-AC-000078 实扫登记：Capcom、日本、1993、状态 planned。
- id=cps2、era=1993、category=game-console（对齐 cps1）、media_hint=cartridge 枚举直取。
- assemblies 实测 5 件：mainboard 128、cpu 104、graphics_chip 120、qsound_board 120、rom_board 112；其中 qsound_board 替换 sound_module 差异化，QSound 识别件。
- components m68000_cpu / graphics_ic / sound_ic 挂 mainboard。
- output_sinks 单视频 external_crt。
- MAME `cps2` 候选登记，标注 [需核实]。
- 目录回填方案仅登记、不落地。

## 四、验收结果

准备卡字节数 6895 达标；五节标题命中；G-AC-000078 实扫信息（Capcom、日本、1993、planned）齐全；meta 字段枚举直取；assemblies 5 件与 components 挂载、output_sinks 均已登记；MAME 候选 [需核实] 标注到位。与任务书无漂移，全部验收项通过，产包实作由 335-I 承接。综上，CPS-2 准备卡各验收项全部达标，本任务完成。

## 五、与任务书的漂移

对齐 335-H 任务书，无漂移。qsound_board 替换 sound_module 系差异化登记，QSound 识别件显式标注；目录回填方案仅登记不落地，产包实作由 335-I 承接。

## 六、红线自检

纯文档零联网，未下载任何二进制/贴图；未改 jsonl；未动 01/02/03/04 线。
