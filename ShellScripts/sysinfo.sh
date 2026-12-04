#!/bin/bash
# Author: Yash Kataria

echo "=========================================="
echo "Name: Yash Kataria | Roll No: 26010XXXXX | Date: $(date)"
echo "=========================================="
echo "CPU Model : $(lscpu | awk -F: '/Model name/ {gsub(/^ +/,"",$2); print $2; exit}')"
echo "CPU Cores : $(nproc)"
echo "------------------------------------------"
free -h | awk '/^Mem:/ {print "Total Memory: "$2"  |  Used Memory: "$3}'
echo "------------------------------------------"
echo "Top 3 processes by CPU usage:"
ps aux | sort -nrk 3 | head -3 | awk '{print $11, "(CPU: "$3"%)"}'
echo "------------------------------------------"
echo "Report generated successfully."
