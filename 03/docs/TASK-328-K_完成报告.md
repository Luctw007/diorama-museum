# TASK-328-K 完成报告

## 交付物清单

- [x] `docs/research/第四批研究卡路径与证据段登记表_v1.md`（2082 字节，≥2000 达标）

## 执行摘要

补 308-F 缺的 research_doc 路径与证据编号两列：①10 台逐台登记表（device_id + 目录 id 9 真号 planned + 850 占位 M-MP-000172 + research_doc 路径 + 证据段 S137–S156）；②补齐声明；③850 占位口径（不代裁决）；④版本唯一声明。

## 验收日志

```
verify_all --daily --cache：82/84 通过（m0/m1b 为 01 线网关运行时问题，非 03 线）
catalog_ingest --gate：摄取 5 文件 1583 行，错误 0，rc=0
```

## 与任务书的漂移

无。10 台登记表 + research_doc/证据段两列补齐 + 850 占位口径行命中。

## 红线声明

只登记不实际改 jsonl、不 allocate、不产包、不代定案；850 为补录占位待裁决。
