#!/bin/bash
# Script: log_monitor.sh
# Description: Monitors system logs for errors

LOG_FILE="/var/log/syslog"
KEYWORD="error"

echo "Searching for '$KEYWORD' in $LOG_FILE"
grep -i "$KEYWORD" "$LOG_FILE" | tail -n 10

if [ $? -eq 0 ]; then
    echo "Displayed recent log entries."
else
    echo "No matching logs found."
fi
