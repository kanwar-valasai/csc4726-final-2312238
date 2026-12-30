
#!/bin/bash

# CSC 4726 Final Project - Team Backup Script

if [ -z "$1" ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi

TEAM="$1"
SOURCE="/srv/$TEAM"
BACKUP_DIR="/srv/backups"
DATE=$(date +%F)
BACKUP_FILE="$BACKUP_DIR/${TEAM}_${DATE}.tar.gz"

# Check whether the team directory exists
if [ ! -d "$SOURCE" ]; then
    echo "$SOURCE does not exist"
    exit 1
fi

# Create compressed backup
tar -czf "$BACKUP_FILE" "$SOURCE"

echo "Backup saved to $BACKUP_FILE"

