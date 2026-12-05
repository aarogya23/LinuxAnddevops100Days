echo "Linux Process Monitoring"
echo "Date: $(date)"

echo "----------------------------------"
echo "Running Processes:"
ps aux

echo "----------------------------------"
echo "Total process:"
ps aux | wc -l


echo "----------------------------------"
echo "Memory Usage:"
free -h

echo "---------------------------------"
echo "Disk Usage:"
df -h
