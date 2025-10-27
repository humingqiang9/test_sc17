#!/bin/bash

# Function to create a backup of a directory to a timestamped folder
backup_directory() {
    local source_dir="$1"
    local dest_base_dir="${2:-./backups}"
    
    # Check if source directory is provided
    if [ -z "$source_dir" ]; then
        echo "Usage: $0 <source_directory> [destination_base_directory]"
        echo "Example: $0 /home/user/documents /backup/location"
        exit 1
    fi
    
    # Check if source directory exists
    if [ ! -d "$source_dir" ]; then
        echo "Error: Source directory '$source_dir' does not exist."
        exit 1
    fi
    
    # Create destination base directory if it doesn't exist
    mkdir -p "$dest_base_dir"
    
    # Generate timestamp for the backup folder
    timestamp=$(date +"%Y%m%d_%H%M%S")
    backup_folder="$dest_base_dir/backup_$timestamp"
    
    # Create the backup folder
    mkdir -p "$backup_folder"
    
    # Get the basename of the source directory for the backup name
    dir_name=$(basename "$source_dir")
    backup_path="$backup_folder/$dir_name"
    
    echo "Backing up '$source_dir' to '$backup_path'..."
    
    # Perform the backup using rsync for efficiency
    if command -v rsync >/dev/null 2>&1; then
        rsync -av --progress "$source_dir/" "$backup_path/"
    else
        # Fallback to cp if rsync is not available
        cp -r "$source_dir" "$backup_path"
    fi
    
    echo "Backup completed successfully!"
    echo "Backup location: $backup_path"
}

# Call the function with all passed arguments
backup_directory "$@"