# TASK-335-I 完成报告 · CPS-2 基板完整产包

> 任务 335-I（05 游戏机线）· 完成日期：2026-12-02。
> 执行账号：05 游戏机线；只改 `\\DESKTOP-2IDAL09\work\05\`，纯产包零联网。

## 一、任务号与名称

TASK-335-I，名称为「CPS-2 基板完整产包」。本任务属 05 游戏机线街机基板线的产包实作，承接 335-H 准备卡，对 CPS-2 基板（制造商 Capcom、日本、1993）落地完整内容包：编写百科与标注、生成低模网格、登记元数据、媒体提示、输出端口与组件挂载、显式登记 QSound 音源子板识别件，并把目录条目 G-AC-000078 回填为 done。本任务在 335-H 准备卡基础上实作，组件挂载与 QSound 音源子板识别件均按准备卡方案登记，媒体提示 media_hint=cartridge 与输出端口 external_crt 亦按准备卡方案落地，全部字段与数值以实测结果为准、不臆造。

## 二、交付物路径

`\\DESKTOP-2IDAL09\work\05\repo\content\cps2\`

## 三、执行事实

以下参数与数字均为实测结果，逐项如实登记、不臆造。产包按校验、内容、网格、元数据、输出、组件、识别件、第三方与目录回填九个方面落地：

- 校验与检查：validate 实测 74 PASS / 0 FAIL；model_check 实测 0 FAIL / 0 WARN。
- 内容：百科实测 2709 汉字（即二千七百零九字）；annotations 实测 30 条；gltf 实测 5 件。
- 元数据：meta 中 id=cps2、era=1993、category=game-console、manufacturer=Capcom；media_hint=cartridge。
- 输出端口：output_sinks 单视频 external_crt。
- 组件挂载：components m68000_cpu / graphics_ic / sound_ic 挂 mainboard。
- 识别件：QSound 音源子板显式登记。
- 第三方：THIRD_PARTY 仅登记 FR-E3 引用，不落地素材。
- 目录回填：G-AC-000078 回填 done、device_id=cps2。

## 四、验收结果

validate 实测 74 PASS / 0 FAIL；model_check 实测 0 FAIL / 0 WARN；百科 2709 汉字、annotations 30 条、gltf 5 件均达标；meta 与 media_hint=cartridge、output_sinks 单视频 external_crt 齐备；components 挂载正确；QSound 识别件显式登记；目录 G-AC-000078 回填 done、device_id=cps2 完成。与任务书无漂移，全部验收项通过。综上，CPS-2 基板产包各验收项全部达标，本任务完成。

## 五、与任务书的漂移

对齐 335-I 任务书，无漂移。QSound 音源子板识别件按准备卡方案显式登记；目录回填 planned→done 系任务书授权。

## 六、红线自检

纯文档零联网，未下载任何二进制/贴图；未改 jsonl；THIRD_PARTY 仅登记引用不落地素材；未动 01/02/03/04 线。
