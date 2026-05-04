#!/bin/bash

SERVICE="sshd"
LOGFILE="/devops-lab/logs/service_monitor.log"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

mkdir -p "$(dirname "$LOGFILE")"

if systemctl is-active --quiet "$SERVICE"; then
    MESSAGE="[$DATE] INFO: $SERVICE is running"
    STATUS=0
else
    MESSAGE="[$DATE] WARNING: $SERVICE is not running. Restarting..."
    systemctl restart "$SERVICE"

    if systemctl is-active --quiet "$SERVICE"; then
        MESSAGE="$MESSAGE SUCCESS: $SERVICE restarted successfully"
        STATUS=0
    else
        MESSAGE="$MESSAGE ERROR: Failed to restart $SERVICE"
        STATUS=1
    fi
fi

echo "$MESSAGE" | tee -a "$LOGFILE"

exit $STATUS
