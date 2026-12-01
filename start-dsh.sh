#!/bin/bash
# start-dsh.sh —— dsh 宿主程序包装（cored hostprog 拉起；2026-12-01 架构反转 core 为主）
# 与原 systemd 单元同参同环境（gh-token env），由 scheme runtime.hostPrograms 声明拉起。
export HOME=/home/friddle
# 单飞锁（hostprog 拉起防重——端口独占语义由锁先行判定）：锁活=prompt 拉起竞争归零
LOCK=/home/friddle/.dsh/dsh-host.lock
if [ -f "$LOCK" ] && kill -0 "$(cat $LOCK)" 2>/dev/null; then
  echo "[start-dsh] 已有实例 pid=$(cat $LOCK) 在跑——本次拉起退出（单飞）" >&2
  exit 0
fi
echo $$ > "$LOCK"
. /home/friddle/.dsh/gh-token.env 2>/dev/null
# 降权（hostprog 可能由 root-cored 拉起——dsh 必须 friddle 身份跑，否则 /root/.env、git 面全 EACCES）
if [ "0" = "0" ]; then
  exec sudo -u friddle -H /usr/local/lib/nodejs/node-v24.19.0-linux-x64/bin/dsh --profile core-system --no-open     --trusted-host core-agent.service.code27.cn     --trusted-host sybran-agent.service.code27.cn     --trusted-host 10.10.32.131:3081     --trusted-host 10.10.32.131
fi
exec /usr/local/lib/nodejs/node-v24.19.0-linux-x64/bin/dsh --profile core-system --no-open \
  --trusted-host core-agent.service.code27.cn \
  --trusted-host sybran-agent.service.code27.cn \
  --trusted-host 10.10.32.131:3081 \
  --trusted-host 10.10.32.131
trap 'rm -f "$LOCK"' EXIT
