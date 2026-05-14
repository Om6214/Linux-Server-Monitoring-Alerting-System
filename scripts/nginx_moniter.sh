#!/bin/bash

SERVICE="nginx"
LOGFILE="/var/log/selfheal.log"

if ! systemctl is-active --quiet $SERVICE
then
    echo "$(date) : nginx service down. Restarting..." >> $LOGFILE
    systemctl restart $SERVICE

    if systemctl is-active --quiet $SERVICE
    then
        echo "$(date) : nginx restarted successfully." >> $LOGFILE
    else
        echo "$(date) : FAILED to restart nginx." >> $LOGFILE
    fi
fi