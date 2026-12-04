#!/bin/bash
# Author: Harsh Kumar
# Roll Number: 2601730318
# Description: Prints a formatted system information report.

echo "=========================================="
echo "SYSTEM INFORMATION REPORT"
echo "Name: Harsh Kumar | Roll No: 2601730318 | Date: $(date)"
echo "=========================================="

echo ""
echo "--- CPU Information ---"
lscpu | grep -E "Model name|CPU\(s\):"

echo ""
echo "--- Memory Usage ---"
free -h | awk 'NR==1 {print $0} NR==2 {print "Total: " $2 " | Used: " $3}'

echo ""
echo "--- Top 3 Processes by CPU Usage ---"
ps aux --sort=-%cpu | head -n 4

echo ""
echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
