#!/bin/bash
# Author: Aayush Prasad | Roll No: 2601730344
# Description: Prints a formatted system information report.

STUDENT_NAME="Aayush Prasad"
ROLL_NO="2601730344"
CURRENT_DATE="$(date '+%Y-%m-%d %H:%M:%S %Z')"

CPU_MODEL="$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
CPU_CORES="$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"

MEM_TOTAL="$(free -h | awk '/^Mem:/ {print $2}')"
MEM_USED="$(free -h | awk '/^Mem:/ {print $3}')"

echo "========================================================================"
echo "System Info Report | ${STUDENT_NAME} (Roll No: ${ROLL_NO}) | ${CURRENT_DATE}"
echo "========================================================================"
echo ""
echo "CPU Information:"
echo "  Model : ${CPU_MODEL}"
echo "  Cores : ${CPU_CORES}"
echo ""
echo "Memory Usage:"
echo "  Total : ${MEM_TOTAL}"
echo "  Used  : ${MEM_USED}"
echo ""
echo "Top 3 Processes by CPU Usage:"
printf "  %-8s %-24s %8s %8s\n" "PID" "COMMAND" "%CPU" "%MEM"
ps -eo pid,comm,%cpu,%mem --no-headers | sort -k3 -nr | head -n 3 | awk '{printf "  %-8s %-24s %7s%% %7s%%\n", $1, $2, $3, $4}'
echo ""
echo "========================================================================"
echo "Report generated successfully."
