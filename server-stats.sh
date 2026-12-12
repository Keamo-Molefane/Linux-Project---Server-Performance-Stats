#!/bin/bash

echo "================================"
echo "       SERVER PERFORMANCE"
echo "================================"

echo ""
echo "SYSTEM INFORMATION"
echo "------------------"

echo "Hostname: $(hostname)"
echo "OS: $(grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2)"
echo "Kernel: $(uname -r)"
echo "Uptime: $(uptime -p)"
echo "---------"
echo "CPU USAGE"
echo "---------"

cpu_usage=$(top -bn2 -d 1 | grep "Cpu(s)" | tail -n 1 | awk '{print 100 - $8}')

printf "CPU Usage: %.2f%%\n" "$cpu_usage"
echo "------------"
echo "MEMORY USAGE"
echo "------------"

memory_info=$(free -m)

total_memory=$(echo "$memory_info" | awk '/^Mem:/ {print $2}')
available_memory=$(echo "$memory_info" | awk '/^Mem:/ {print $7}')

used_memory=$((total_memory - available_memory))

memory_percentage=$(awk -v used="$used_memory" -v total="$total_memory" 'BEGIN {printf "%.2f", (used/total)*100}')

echo "Total Memory: ${total_memory} MB"
echo "Used Memory: ${used_memory} MB"
echo "Available Memory: ${available_memory} MB"
echo "Memory Usage: ${memory_percentage}%"
echo "----------"
echo "DISK USAGE"
echo "----------"

disk_info=$(df -h /)

total_disk=$(echo "$disk_info" | awk 'NR==2 {print $2}')
used_disk=$(echo "$disk_info" | awk 'NR==2 {print $3}')
available_disk=$(echo "$disk_info" | awk 'NR==2 {print $4}')
disk_percentage=$(echo "$disk_info" | awk 'NR==2 {print $5}')

echo "Total Disk: $total_disk"
echo "Used Disk: $used_disk"
echo "Available Disk: $available_disk"
echo "Disk Usage: $disk_percentage"
echo "-------------"
echo "NETWORK USAGE"
echo "-------------"

network_interface=$(ip route | awk '/default/ {print $5; exit}')
network_path="/sys/class/net/$network_interface/statistics"

received_bytes=$(cat "/sys/class/net/$network_interface/statistics/rx_bytes")
transmitted_bytes=$(cat "/sys/class/net/$network_interface/statistics/tx_bytes")

received_mb=$(awk -v bytes="$received_bytes" 'BEGIN {printf "%.2f", bytes/1048576}')
transmitted_mb=$(awk -v bytes="$transmitted_bytes" 'BEGIN {printf "%.2f", bytes/1048576}')

echo "Network Interface: $network_interface"
echo "Data Received: ${received_mb} MB"
echo "Data Transmitted: ${transmitted_mb} MB"

echo "-------------"
echo "NETWORK SPEED"
echo "-------------"

old_received=$(cat "$network_path/rx_bytes")
old_transmitted=$(cat "$network_path/tx_bytes")

sleep 1

new_received=$(cat "$network_path/rx_bytes")
new_transmitted=$(cat "$network_path/tx_bytes")

download_speed=$((new_received - old_received))
upload_speed=$((new_transmitted - old_transmitted))

download_mbps=$(awk -v bytes="$download_speed" 'BEGIN {printf "%.2f", (bytes * 8) / 1000000}')
upload_mbps=$(awk -v bytes="$upload_speed" 'BEGIN {printf "%.2f", (bytes * 8) / 1000000}')

echo "Download Speed: ${download_mbps} Mbps"
echo "Upload Speed: ${upload_mbps} Mbps"

