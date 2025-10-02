#!/bin/bash

# Folders
LOG_DIR="./logs"            # Folder containing your log files
BACKUP_DIR="./backup"       # Folder to store backups
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/logs_backup_$TIMESTAMP.tar.gz"

# Create backup folder if it doesn't exist
mkdir -p $BACKUP_DIR

# Compress all log files into a single file
tar -czf $BACKUP_FILE $LOG_DIR/*.log

# Keep a record of backups
echo "[$(date)] Backup created: $BACKUP_FILE" >> backup_history.log

# Print success message
echo "✅ Backup successful! File: $BACKUP_FILE"

