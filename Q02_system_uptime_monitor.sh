#!/bin/bash

#---------------------------------------------
# Script Name: Q02_system_uptime_monitor.sh
# Description: Displays system uptime and refreshes every 5 seconds
# Author: Ritik Madan
#----------------------------------------------


set -euo pipefail

REFRESH_INTERVAL=5


while true; do
	clear
	echo "========System Uptime Monitor==========="
	echo "Last Updated at: $(date)"
	echo
	uptime
	echo
	echo "Refreshing every ${REFRESH_INTERVAL} seconds.."
	echo "$REFRESH_INTERVAL"
done


