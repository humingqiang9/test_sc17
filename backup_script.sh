#!/bin/bash

# Check if source directory is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <source_directory> [destination_directory]"
    echo "Example: $0 /path/to/source /path/to/backup/location"
    exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-./backups}"  # Default to ./backups if not specified

# Validate source directory
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist."
    exit 1
fi

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp for backup folder name
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_NAME="backup_$(basename "$SOURCE_DIR")_$TIMESTAMP"
BACKUP_PATH="$DEST_DIR/$BACKUP_NAME"

# Create the backup directory
mkdir -p "$BACKUP_PATH"

# Perform the backup using rsync for efficiency
echo "Starting backup of '$SOURCE_DIR' to '$BACKUP_PATH'..."
rsync -av --progress "$SOURCE_DIR/" "$BACKUP_PATH/"

# Check if backup was successful
if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup location: $BACKUP_PATH"
else
    echo "Backup failed!"
    exit 1
fi