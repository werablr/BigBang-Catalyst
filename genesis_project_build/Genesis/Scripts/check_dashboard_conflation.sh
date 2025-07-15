#!/bin/bash
# check_dashboard_conflation.sh
# This script checks that Catalyst dashboard templates do not contain Genesis-specific references.

DASHBOARD_FILE="./catalyst/Templates/Dashboard.html"

if [ ! -f "$DASHBOARD_FILE" ]; then
    echo "❌ Dashboard.html not found at expected location: $DASHBOARD_FILE"
    exit 1
fi

echo "🔍 Checking $DASHBOARD_FILE for Genesis contamination..."

# Patterns that must not appear in the Catalyst template
DECLARE_BLOCKERS=(
    "Genesis_Command.md"
    "GENESIS_"
    "/genesis/"
    "Brian Rogers"
    "A.1.1"
    "Project Genesis"
)

FAIL=0
for BLOCKER in "${DECLARE_BLOCKERS[@]}"; do
    if grep -q "$BLOCKER" "$DASHBOARD_FILE"; then
        echo "🚫 Found disallowed term: '$BLOCKER'"
        FAIL=1
    fi
done

if [ "$FAIL" -eq 0 ]; then
    echo "✅ Dashboard.html passed conflation check. No Genesis references found."
    exit 0
else
    echo "❌ Dashboard.html failed conflation check. Please remove Genesis-specific content."
    exit 1
fi