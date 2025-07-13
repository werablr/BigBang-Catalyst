#!/bin/bash

set -e

TARGET="ProjectTemplateSystem_v1.md"
BACKUP="${TARGET}.bak"
TMP="${TARGET}.tmp"
LOG_START="<!-- BEGIN GIT LOG -->"
LOG_END="<!-- END GIT LOG -->"

# 1. Safety: Check file exists and is not empty
if [ ! -s "$TARGET" ]; then
    echo "Error: $TARGET is missing or empty"
    exit 1
fi

# 1.1 Check for presence of both log markers
if ! grep -q "$LOG_START" "$TARGET" || ! grep -q "$LOG_END" "$TARGET"; then
    echo "Error: Missing log markers ($LOG_START or $LOG_END) in $TARGET"
    exit 1
fi

# 2. Backup
cp "$TARGET" "$BACKUP"

# 3. Inject git log between markers (only if markers exist)
awk -v start="$LOG_START" -v end="$LOG_END" '
    BEGIN {inlog=0}
    $0 ~ start {
        print
        print "```log";
        if (system("git log --oneline --decorate | head -n 30") != 0) {
            print "Error: git log failed"; exit 1;
        }
        print "```";
        inlog=1; next
    }
    $0 ~ end {inlog=0}
    !inlog {print}
' "$BACKUP" > "$TMP"

# 4. Validate output
if [ ! -s "$TMP" ] || [ $(wc -l < "$TMP") -lt 10 ]; then
    echo "Error: Output file is empty or too small. Restoring backup."
    mv "$BACKUP" "$TARGET"
    rm -f "$TMP"
    exit 1
fi

# 5. Replace original
mv "$TMP" "$TARGET"
rm -f "$BACKUP"
echo "SUCCESS: Git log injected into $TARGET"