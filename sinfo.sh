#!/bin/bash
LOG_FILE="/home/manisha/sinfo.log"

{
  echo "---- System Info: $(date '+%Y-%m-%d %H:%M:%S') ----"
  echo ""
  
  echo "[CPU Load]"
  uptime | awk -F'load average:' '{print $2}'
  echo ""

  echo "[Memory Usage]"
  free -h
  echo ""

  echo "[Disk Usage]"
  df -h
  echo ""

  echo "[Uptime]"
  uptime -p
  
  echo "---------------------------------------------"
} >> "$LOG_FILE"
