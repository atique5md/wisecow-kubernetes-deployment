
#!/bin/bash

# Application Health Checker
# Objective 4 - DevOps Assignment

# Application configuration
APP_URL="${1:-http://wisecow-service:4499/}"
LOG_FILE="$HOME/devops-assignment/logs/application-health.log"

# Timeout configuration
CONNECT_TIMEOUT=5
MAX_TIME=10

# Create log directory
mkdir -p "$(dirname "$LOG_FILE")"

# Get timestamp
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# Check application HTTP status
HTTP_STATUS=$(curl -sS -L \
    -o /dev/null \
    -w "%{http_code}" \
    --connect-timeout "$CONNECT_TIMEOUT" \
    --max-time "$MAX_TIME" \
    "$APP_URL" 2>/dev/null)

# Handle empty response
HTTP_STATUS="${HTTP_STATUS:-000}"

# Determine application status
if [[ "$HTTP_STATUS" =~ ^2[0-9][0-9]$ ]]; then
    STATUS="UP"
    MESSAGE="Application is functioning correctly"
else
    STATUS="DOWN"
    MESSAGE="Application is unavailable or returned an unsuccessful HTTP response"
fi

# Display result
echo "===================================="
echo "      APPLICATION HEALTH CHECK"
echo "===================================="
echo "URL: $APP_URL"
echo "HTTP Status: $HTTP_STATUS"
echo "Application Status: $STATUS"
echo "Message: $MESSAGE"
echo "Time: $TIMESTAMP"
echo "===================================="

# Save result to log
echo "$TIMESTAMP | URL: $APP_URL | HTTP: $HTTP_STATUS | STATUS: $STATUS | $MESSAGE" \
    >> "$LOG_FILE"

# Exit status: 0 = UP, 1 = DOWN
if [[ "$STATUS" == "UP" ]]; then
    exit 0
else
    exit 1
fi

