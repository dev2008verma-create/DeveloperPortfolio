
#!/bin/bash

# Author: Dev Verma
# Roll Number: 2601010058
# Purpose: Generate a system information report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Dev Verma"
echo "Roll Number: 2601010058"
echo "Date: $(date)"
echo "------------------------------------------"

echo ""
echo "CPU INFORMATION"
echo "------------------------------------------"
lscpu | grep -E 'Model name|^CPU\(s\):' | head -2

echo ""
echo "MEMORY INFORMATION"
echo "------------------------------------------"
free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE"
echo "------------------------------------------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
