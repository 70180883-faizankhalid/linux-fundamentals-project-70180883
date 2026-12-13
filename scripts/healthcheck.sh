#!/bin/bash

# Check website availability and record the result.

PROJECT_DIR="/home/ubuntu/linux-fundamentals-project"
LOG_FILE="$PROJECT_DIR/healthcheck.log"
URL="http://localhost/health.txt"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

if curl -fsS "$URL" | grep -qx "OK"; then
    echo "$TIMESTAMP - Health check: OK"
    echo "$TIMESTAMP - Health check: OK" >> "$LOG_FILE"
    exit 0
else
    echo "$TIMESTAMP - Health check: FAILED" >&2
    echo "$TIMESTAMP - Health check: FAILED" >> "$LOG_FILE"
    exit 1
fi
