#!/bin/bash

find /tmp -type f -mtime +2 -delete
find /var/log -type f -name "*.old" -delete