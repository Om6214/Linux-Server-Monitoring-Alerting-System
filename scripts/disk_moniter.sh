#!/bin/bash

THRESHOLD=80
LOGFILE="/var/log/diskalerts.log"

USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$USAGE" -gt "$THRESHOLD" ]
then
    echo "$(date) : Disk usage critical: ${USAGE}%" >> $LOGFILE
fi