#!/bin/bash
LOG_FILE="/var/log/sysinfo.log"

{
echo "System Info : $(date '+%Y-%m-%d %H:%M:%S')"
echo "CPU load: $(uptime | awk -F'load average:' '{print $2}')"
echo ""
echo "Memory usage:"
free -h
echo ""
echo "Disk usage:"
df -h
echo ""
echo "Uptime: $(uptime -p)"
echo "-------------------------------------------------"
} >> "$LOG_FILE"
