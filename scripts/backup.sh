#!/bin/bash

# Create a timestamped website backup and retain the latest three backups.

PROJECT_DIR="/home/ubuntu/linux-fundamentals-project"
BACKUP_DIR="/home/ubuntu/backups"
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')

mkdir -p "$BACKUP_DIR" || {
    echo "Error: Cannot create backup directory." >&2
    exit 1
}

BACKUP_FILE="$BACKUP_DIR/portfolio_$TIMESTAMP.tar.gz"

if ! tar -czf "$BACKUP_FILE" \
    -C "$PROJECT_DIR" site Dockerfile; then
    echo "Error: Backup creation failed." >&2
    exit 2
fi

echo "Backup created: $BACKUP_FILE"

BACKUP_COUNT=$(find "$BACKUP_DIR" -maxdepth 1 -type f -name 'portfolio_*.tar.gz' | wc -l)

if [ "$BACKUP_COUNT" -gt 3 ]; then
    find "$BACKUP_DIR" -maxdepth 1 -type f -name 'portfolio_*.tar.gz' \
        -printf '%T@ %p\n' | sort -nr | tail -n +4 | cut -d' ' -f2- | xargs -r rm --
fi

echo "Backup completed. Latest three backups are retained."
exit 0
