#!/bin/bash
# log_monitor.sh - Monitors logs for errors and alerts

LOG_FILE="/var/log/syslog"
KEYWORD="error"
ALERT_FILE="$HOME/log_alerts.txt"

echo "🔍 Scanning logs for '$KEYWORD'..."
grep -i "$KEYWORD" "$LOG_FILE" > "$ALERT_FILE"

if [ -s "$ALERT_FILE" ]; then
    echo "⚠️ Errors found! Saved to $ALERT_FILE"
else
    echo "✅ No errors found in logs."
fi
