#!/bin/bash
# start-dsh.sh —— dsh 宿主程序包装（cored hostprog 拉起；2026-12-01 架构反转 core 为主）
# 与原 systemd 单元同参同环境（gh-token env），由 scheme runtime.hostPrograms 声明拉起。
export HOME=/home/friddle
. /home/friddle/.dsh/gh-token.env 2>/dev/null
exec /usr/local/lib/nodejs/node-v24.19.0-linux-x64/bin/dsh --profile core-system --no-open \
  --trusted-host <core-agent-host> \
  --trusted-host <sybran-agent-host> \
  --trusted-host 203.0.113.131:3081 \
  --trusted-host 203.0.113.131
