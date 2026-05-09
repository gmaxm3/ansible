#!/bin/sh

URL="http://127.0.0.1:91/server-status?auto"
DATA="$(curl -fsS -m 10 "$URL" 2>/dev/null)" || exit 1

get_val() {
  # exact "Key: value" match; prints the 2nd column
  echo "$DATA" | awk -v k="$1" '$1==k":" {print $2; exit}'
}

case "$1" in
  # --- raw metrics (recommended) ---
  total_accesses)       echo "$DATA" | awk '/^Total Accesses:/ {print $3; exit}' ;;
  busy_workers)         get_val "BusyWorkers" ;;
  idle_workers)         get_val "IdleWorkers" ;;
  req_per_sec)          get_val "ReqPerSec" ;;
  bytes_per_sec)        get_val "BytesPerSec" ;;
  bytes_per_req)        get_val "BytesPerReq" ;;
  duration_per_req_ms)  get_val "DurationPerReq" ;;
  uptime_seconds)       get_val "ServerUptimeSeconds" ;;
  scoreboard)           echo "$DATA" | awk -F': ' '/^Scoreboard:/ {print $2; exit}' ;;
  *)
    echo "Usage: $0 {total_accesses|busy_workers|idle_workers|req_per_sec|bytes_per_sec|bytes_per_req|duration_per_req_ms|uptime_seconds|scoreboard}"
    exit 2
    ;;
esac
