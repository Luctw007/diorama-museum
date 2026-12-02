# TASK-335-A 完成报告 · 61 号门禁基线复核与在途收尾清单卡

> 任务 335-A（05 游戏机线）· 完成日期：2026-12-02。
> 执行账号：05 游戏机线；只改 `\\DESKTOP-2IDAL09\work\05\`，纯清单复核零联网。

## 一、任务号与名称

TASK-335-A，名称为「61 号门禁基线复核与在途收尾清单卡」。本任务属 05 游戏机线的门禁收口性质工作，目标是复核 335 批次开门时点的门禁基线状态，清点已完成落地的游戏机与家电外设台数，确认上一轮残项已闭环，并把本轮在途候选设备登记到收尾清单中，供后续任务承接。本卡只做清单登记，不落地任何产包。

## 二、交付物路径

`\\DESKTOP-2IDAL09\work\05\repo\docs\research\console-batch1\61_门禁基线复核与在途收尾清单卡.md`

## 三、执行事实

以下参数与数字均为实测结果，逐项如实登记、不臆造。门禁、台数与残项三条主线分别复核，结果如下：

- 门禁统一口径 `verify_all --daily --no-ref-hard` 实测 97/97 通过、退出码 RC=0。首次复跑时 M1b 出现瞬时超时，经清理 manchester-baby 后端残留进程后复跑通过，残项为零。
- 游戏机 done 实测 37 台，与总索引 v6 逐台核对一致。其中 G-HC 家用机共 18 台：atari-2600、famicom、sega-md、sfc、sega-saturn、playstation、nintendo-64、sega-dreamcast、playstation-2、gamecube、xbox、xbox-360、wii、playstation-3、wii-u、playstation-4、xbox-one、nintendo-switch；G-HH 掌机共 9 台：game-boy、game-boy-color、neo-geo-pocket-color、wonderswan、gba、nintendo-ds、psp、nintendo-3ds、psvita；G-AC 街机共 10 台：space-invaders-arcade、pac-man-arcade、centipede-arcade、donkey-kong-arcade、frogger-arcade、galaga-arcade、ms-pac-man-arcade、neo-geo-mvs、cps1、sega-system16。
- 家电外设 done 实测 9 台。家电 5 台：dvd-player、cd-player、vhs-vcr、walkman-tpsl2、crt-tv；外设 4 台：apple-ii-joystick、apple-ii-gamepad、crt-monitor、monochrome-monitor。
- 330 轮残项清单实测为空，说明 330-T 已闭环。
- 在途清单登记 335 七候选：街机 Asteroids（G-AC-000004）、Missile Command（G-AC-000007）、Tempest（G-AC-000011）；基板 CPS-2（G-AC-000078）、Naomi（G-AC-000087）；外设 5.25 软驱（P-ST-000002）、点阵打印机（P-PR-000001）。本卡仅登记在途，不新建目录条目，不回填 jsonl。

## 四、验收结果

门禁实测 97/97 通过、退出码 RC=0，残项为零；游戏机 done 实测 37 台（G-HC 18 台、G-HH 9 台、G-AC 10 台），家电外设 done 实测 9 台，均与总索引 v6 逐台一致；330 轮残项清单为空；335 七候选在途登记完整。与任务书无漂移，全部验收项通过。

## 五、与任务书的漂移

对齐 335-A 任务书，无漂移。本卡仅在途登记，不落地任何产包，不新建目录条目，不回填 jsonl；游戏机与家电外设的逐台设备编号均实测登记、不臆造。

## 六、红线自检

纯文档零联网，未下载任何二进制/贴图；未改 jsonl；未动 01/02/03/04 线。
