#!/bin/bash
# Script: backup.sh
# Description: Creates compressed backup of Documents folder

SOURCE="$HOME/Documents"
DEST="$HOME/backup_$(date +%Y%m%d_%H%M%S).tar.gz"

echo "Starting backup of $SOURCE..."
tar -czf "$DEST" "$SOURCE"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
else
    echo "Backup failed!"
fi
