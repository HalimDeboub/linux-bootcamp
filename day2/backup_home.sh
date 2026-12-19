#!/bin/bash
BACKUP_DIR="/var/backups/home_backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/home_$TIMESTAMP.tar.gz" /home 2>/dev/null
echo "[$TIMESTAMP] Backup completed: $BACKUP_DIR/home_$TIMESTAMP.tar.gz" >> /var/log/home_backup.log
