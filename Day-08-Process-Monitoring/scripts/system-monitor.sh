echo "------- System Monitoring Reports ---------"

echo ""
echo "Current Date and Time:"
date

echo ""
echo "System Update:"
uptime

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "Disk Usage:"
df -h

echo ""
echo "Top Running Process:"
ps aux --sort=-%cpu | head -n 6

echo ""

echo "------------- Report Completed -------------"
