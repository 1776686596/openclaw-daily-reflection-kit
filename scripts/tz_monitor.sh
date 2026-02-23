#!/usr/bin/env bash
set -euo pipefail

URL="https://tz.daisheng.xyz/api/rpc2"
THRESHOLD=420
STATE_FILE="/tmp/tz-node-monitor-state.json"
TARGET="user:<YOUR_FEISHU_OPEN_ID>"

NOW_UTC=$(date -u +%s)
NOW_BJ=$(TZ=Asia/Shanghai date '+%Y-%m-%d %H:%M:%S')

RAW=$(curl -fsS "$URL" -H 'content-type: application/json' -d '{"jsonrpc":"2.0","id":1,"method":"common:getNodes","params":{}}' || true)
[ -n "$RAW" ] || exit 0

LINES=$(printf '%s' "$RAW" | jq -r --argjson now "$NOW_UTC" '
  if (.result|type)!="object" then empty else
  .result
  | to_entries[]
  | .value
  | {name, updated_at}
  | select(.name != null and .updated_at != null)
  | .age=($now - ((.updated_at|fromdateiso8601)//0))
  | [.name, .updated_at, (.age|tostring)]
  | @tsv
  end
' 2>/dev/null || true)

[ -n "$LINES" ] || exit 0

OFFLINE=$(printf '%s\n' "$LINES" | awk -F '\t' -v t="$THRESHOLD" '$3>t {print}')

LAST_SIG=""
if [ -f "$STATE_FILE" ]; then
  LAST_SIG=$(jq -r '.last_signature // ""' "$STATE_FILE" 2>/dev/null || true)
fi

if [ -z "$OFFLINE" ]; then
  # 恢复正常后清空状态，不发送消息
  if [ -n "$LAST_SIG" ]; then
    jq -n '{last_signature:""}' > "$STATE_FILE"
  fi
  exit 0
fi

SIG=$(printf '%s\n' "$OFFLINE" | awk -F '\t' '{print $1}' | sort | tr '\n' ',' | sed 's/,$//')
if [ "$SIG" = "$LAST_SIG" ]; then
  exit 0
fi

DETAIL=$(printf '%s\n' "$OFFLINE" | awk -F '\t' '{printf "- %s：延迟 %s 秒（updated_at: %s）\\n",$1,$3,$2}')
MSG="【TZ 节点下线告警】
北京时间：${NOW_BJ}
判定条件：节点更新时间延迟 > ${THRESHOLD} 秒
异常节点：
${DETAIL}检查地址：https://tz.daisheng.xyz/"

openclaw message send --channel feishu --target "$TARGET" --message "$MSG" >/dev/null 2>&1 || true
jq -n --arg sig "$SIG" '{last_signature:$sig}' > "$STATE_FILE"
