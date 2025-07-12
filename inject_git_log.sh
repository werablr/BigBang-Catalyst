#!/bin/bash

# Safety check: Verify the markdown file exists and is not empty
if [ ! -s "ProjectTemplateSystem_v1.md" ]; then
    echo "Error: ProjectTemplateSystem_v1.md is missing or empty"
    exit 1
fi

# Create a backup before making changes
cp ProjectTemplateSystem_v1.md ProjectTemplateSystem_v1.md.backup

# Write the latest 30 git commits to a temporary file
git log --pretty=format:"%h %ad | %s" --date=short | head -n 30 > gitlog.txt

# Replace the content between ```text and ``` that contains [GIT_LOG_PLACEHOLDER]
gawk '
BEGIN {
    in_block = 0
    # Read git log into memory
    while ((getline line < "gitlog.txt") > 0) {
        log_lines[log_count++] = line
    }
    close("gitlog.txt")
}

# When we find ```text followed by [GIT_LOG_PLACEHOLDER]
/^```text$/ {
    print $0  # Print ```text
    getline   # Read next line
    if ($0 ~ /\[GIT_LOG_PLACEHOLDER\]/) {
        # Replace placeholder with actual git log
        for (i = 0; i < log_count; i++) {
            print log_lines[i]
        }
        in_block = 1
        next
    } else {
        # Not our block, print the line we read
        print $0
    }
}

# When in our block and we find closing ```
in_block && /^```$/ {
    print $0
    in_block = 0
    next
}

# Skip lines inside our block
in_block {
    next
}

# Print all other lines
{
    print $0
}
' ProjectTemplateSystem_v1.md > temp.md

# Verify the new file is not empty and is larger than just the git log
if [ -s temp.md ] && [ $(wc -l < temp.md) -gt 50 ]; then
    mv temp.md ProjectTemplateSystem_v1.md
    echo "Git log successfully injected"
    rm ProjectTemplateSystem_v1.md.backup
else
    echo "Error: Generated file seems corrupted, restoring backup"
    mv ProjectTemplateSystem_v1.md.backup ProjectTemplateSystem_v1.md
    rm -f temp.md
    exit 1
fi

# Clean up
rm -f gitlog.txt