{
echo "========================================"
echo "LINUX COMMAND OUTPUTS"
echo "Student: Dev Verma"
echo "Roll Number: 2601010058"
echo "University: K.R. Mangalam University"
echo "Date: $(date)"
echo "========================================"

echo -e "\n1. HOME DIRECTORY CONTENTS"
ls -la ~

echo -e "\n2. RUNNING PROCESSES"
ps aux | head -10

echo -e "\n3. DISK USAGE"
df -h

echo -e "\n4. MEMORY USAGE"
free -h
} > Linux/commands_output.txt
