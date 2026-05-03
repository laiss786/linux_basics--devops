#!/bin/bash

THRESHOLD=80

USAGE=$(df / | grep / | awk '{print $5}' | sed 's/%//g')
DATE=$(date +%Y-%m-%d_%H-%M-%S)

if [ "$USAGE" -gt "$THRESHOLD" ]; then
	echo "WARNING: Disk usage is at ${USAGE}% on ${DATE}" >> disk_alert.log
	echo "WARNING: Disk usage is at ${USAGE}% on ${DATE}"
else
	echo "Disk usage is normal: ${USAGE}% on ${DATE}" >> disk_alert.log
	echo "Disk usage is at ${USAGE}% on ${DATE}"
fi
