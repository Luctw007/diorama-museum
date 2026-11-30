# -*- coding: utf-8 -*-
# MIT License
# Copyright (c) 2026 箱庭电子博物馆（Diorama Computer Museum）项目作者
# SPDX-License-Identifier: MIT
"""网关消息类型清单核对工具（TASK-326-C）：静态扫 gateway.py 与 PROTOCOL.md 两侧比对。

口径：
  发消息类型 = gateway.py 内 `"type": "xxx"` 字符串字面（send/broadcast 等）；
  收消息类型 = gateway.py 内 `mt == "xxx"` 分支判断（handle_msg 分发）；
  PROTOCOL 登记 = PROTOCOL.md 内反引号词集合；
  产出：发/收去重清单 + 未在 PROTOCOL 登记提示（提示级不判 rc）。
用法：python scripts/msg_inventory_check.py
退出码：0=扫描完成（含未登记提示）；1=文件缺失或解析失败。
"""

from __future__ import annotations

import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GATEWAY = os.path.join(REPO, "gw", "gateway.py")
PROTOCOL = os.path.join(REPO, "gw", "PROTOCOL.md")

SEND_RE = re.compile(r'"type"\s*:\s*"([a-z_]+)"')
RECV_RE = re.compile(r'mt == "([a-z_]+)"')
PROTO_WORD_RE = re.compile(r"`([a-z_]+)`")


def main(argv: list[str] | None = None) -> int:
    del argv
    if not os.path.isfile(GATEWAY) or not os.path.isfile(PROTOCOL):
        print("文件缺失：%s / %s" % (GATEWAY, PROTOCOL))
        return 1
    try:
        with open(GATEWAY, encoding="utf-8") as fh:
            gw_text = fh.read()
        with open(PROTOCOL, encoding="utf-8") as fh:
            proto_text = fh.read()
    except OSError as exc:
        print("读取失败：%s" % exc)
        return 1
    sends = sorted(set(SEND_RE.findall(gw_text)))
    recvs = sorted(set(RECV_RE.findall(gw_text)))
    registered = set(PROTO_WORD_RE.findall(proto_text))
    print("网关发出消息类型（去重 %d）：%s" % (len(sends), ", ".join(sends) or "（无）"))
    print("网关接收消息类型（去重 %d）：%s" % (len(recvs), ", ".join(recvs) or "（无）"))
    missing = sorted((set(sends) | set(recvs)) - registered)
    if missing:
        print("[提示] 未在 PROTOCOL.md 登记的消息类型：%s（提示级，不判 rc）"
              % ", ".join(missing))
    else:
        print("[提示] 全部消息类型已在 PROTOCOL.md 登记")
    print("汇总：发 %d / 收 %d / 未登记 %d" % (len(sends), len(recvs), len(missing)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
