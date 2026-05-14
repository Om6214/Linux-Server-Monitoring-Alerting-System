#!/bin/bash

LOGFILE="/var/log/ssh_alerts.log"

FAILED=$(grep "Failed password" /var/log/secure | tail -5)

if [ ! -z "$FAILED" ]
then
    echo "$(date)" >> $LOGFILE
    echo "$FAILED" >> $LOGFILE
    echo "----------------------" >> $LOGFILE
fi