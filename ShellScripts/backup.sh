
#!/bin/bash

# Author: Dev Verma
# Roll Number: 2601010058
# Purpose: Create timestamped compressed folder backups

# Check whether an argument is provided
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# Check whether the source folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist: $SOURCE"
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp and archive filename
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$BACKUP_FILE"

# Create compressed archive
if tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then

    SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Backup filename: $BACKUP_FILE"
    echo "Backup size: $SIZE"

    echo "[$(date)] SUCCESS: $BACKUP_FILE ($SIZE)" >> "$BACKUP_DIR/backup.log"

else
    echo "Error: Backup creation failed."

    echo "[$(date)] FAILED: $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
