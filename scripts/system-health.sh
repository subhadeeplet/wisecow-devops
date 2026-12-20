#!/usr/bin/env bash

set -euo pipefail

echo "======================================"
echo "       SYSTEM HEALTH MONITOR"
echo "======================================"

echo
echo "Hostname:"
hostname

echo
echo "Current Date and Time:"
date

echo
echo "System Uptime and Load:"
uptime

echo
echo "Memory Usage:"
free -h

echo
echo "Disk Usage:"
df -h

echo
echo "Top 5 Processes by CPU Usage:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo
echo "System Health Check Completed."