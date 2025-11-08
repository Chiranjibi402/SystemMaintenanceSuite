#!/bin/bash
# backup.sh - Creates a compressed backup of important directories

BACKUP_SRC="$HOME/Documents"
BACKUP_DEST="$HOME/backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DEST/backup_$DATE.tar.gz"

mkdir -p "$BACKUP_DEST"
tar -czf "$BACKUP_FILE" "$BACKUP_SRC"

echo "✅ Backup completed: $BACKUP_FILE"
