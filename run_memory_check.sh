#!/bin/bash

# Generate a random filename
random_name=$(mktemp --suffix=.sh)

# Execute the memory check script and save output to the randomly named file
echo "#!/bin/bash" > "$random_name"
echo "# Memory check output saved on $(date)" >> "$random_name"
echo "" >> "$random_name"
/workspace/memory_check.sh >> "$random_name"

# Make the output file executable
chmod +x "$random_name"

echo "Memory check output saved to: $random_name"