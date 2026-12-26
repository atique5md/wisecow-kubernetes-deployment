
#!/bin/bash

# System Health Monitoring Script
# Objective 1 - DevOps Assignment

# Thresholds
CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80
PROCESS_THRESHOLD=300

# Log file
LOG_FILE="$HOME/devops-assignment/logs/system-monitor.log"

# Create log directory if missing
mkdir -p "$(dirname "$LOG_FILE")"

# Logging function
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

echo "=========================================="
echo "       SYSTEM HEALTH MONITOR"
echo "=========================================="

log_message "Starting system health check"

# 1. CPU Usage
CPU_IDLE=$(top -bn1 | awk -F',' '/Cpu\(s\)/ {for(i=1;i<=NF;i++) if($i ~ /id/) {gsub(/[^0-9.]/,"",$i); print $i; exit}}')

if [[ -z "$CPU_IDLE" ]]; then
    log_message "WARNING: Unable to read CPU usage"
else
    CPU_USAGE=$(awk -v idle="$CPU_IDLE" 'BEGIN {printf "%.0f", 100-idle}')
    echo "CPU Usage: ${CPU_USAGE}%"

    if (( CPU_USAGE > CPU_THRESHOLD )); then
        log_message "ALERT: CPU usage is above ${CPU_THRESHOLD}% (${CPU_USAGE}%)"
    else
        log_message "OK: CPU usage is normal (${CPU_USAGE}%)"
    fi
fi

# 2. Memory Usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')
echo "Memory Usage: ${MEMORY_USAGE}%"

if (( MEMORY_USAGE > MEMORY_THRESHOLD )); then
    log_message "ALERT: Memory usage is above ${MEMORY_THRESHOLD}% (${MEMORY_USAGE}%)"
else
    log_message "OK: Memory usage is normal (${MEMORY_USAGE}%)"
fi

# 3. Disk Usage
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
echo "Root Disk Usage: ${DISK_USAGE}%"

if (( DISK_USAGE > DISK_THRESHOLD )); then
    log_message "ALERT: Disk usage is above ${DISK_THRESHOLD}% (${DISK_USAGE}%)"
else
    log_message "OK: Disk usage is normal (${DISK_USAGE}%)"
fi

# 4. Running Processes
PROCESS_COUNT=$(ps -e --no-headers | wc -l)
echo "Running Processes: ${PROCESS_COUNT}"

if (( PROCESS_COUNT > PROCESS_THRESHOLD )); then
    log_message "ALERT: Running processes exceed ${PROCESS_THRESHOLD} (${PROCESS_COUNT})"
else
    log_message "OK: Running process count is normal (${PROCESS_COUNT})"
fi

echo "=========================================="

log_message "System health check completed"

echo "Log saved at: $LOG_FILE"

