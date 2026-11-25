#!/bin/bash

#Linux Server Health Check Script
#Project : AWS EC2 Linux Web Server Administration

echo "========================================"
echo " LINUX SERVER HEALTH CHECK"
echo "========================================"

echo
echo "1.HOSTNAME"
hostname

echo
echo "2.OPERATING SYSTEM"
grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2

echo
echo "3.SERVER UPTIME"
uptime -p

echo
echo "4.CPU LOAD"
uptime

echo
echo "5. MEMORY UTILIZATION"
free -h

echo
echo "6. DISK UTILIZATION"
df -h /

echo
echo "7.INODE UTILIZATION"
df -i /

echo
echo "=========================================="
echo "       HEALTH CHECK COMPLETED       "
echo "=========================================="
