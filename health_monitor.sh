#!/bin/bash

echo "================================"
echo "   SYSTEM HEALTH MONITOR"
echo "   Date: $(date)"
echo "================================"

echo ""
echo "--- CPU USAGE ---"
top -bn1 | grep "Cpu(s)" | awk '{print "CPU Usage: " $2 "%"}'

echo ""
echo "--- MEMORY USAGE ---"
free -h | awk 'NR==2{printf "Used: %s / Total: %s (Free: %s)\n", $3,$2,$4}'

echo ""
echo "--- DISK SPACE ---"
df -h / | awk 'NR==2{printf "Used: %s / Total: %s (Available: %s)\n", $3,$2,$4}'

echo ""
echo "--- TOP 5 PROCESSES ---"
ps aux --sort=-%cpu | head -6 | awk '{print $1, $2, $3"%", $11}'

echo ""
echo "================================"
echo "   Report Complete!"
echo "================================"
