#!/bin/bash

echo "--- Running R1.1.validate: Validate Infrastructure Governance ---"

GENESIS_COMMAND_FILE="../genesis_project_build/Genesis/Genesis_Command.md" # Adjust path if necessary

if [ ! -f "$GENESIS_COMMAND_FILE" ]; then
    echo "ERROR: Genesis_Command.md not found at $GENESIS_COMMAND_FILE"
    exit 1
fi

# Read the content of Genesis_Command.md and extract section 3.9
SECTION_3_9_CONTENT=$(sed -n '/### 3\.9 Infrastructure Tracking/,/^4\. Automation, Validation & Enforcement/p' "$GENESIS_COMMAND_FILE" | sed '$d')

if [ -z "$SECTION_3_9_CONTENT" ]; then
    echo "ERROR: Section 3.9 'Infrastructure Tracking' not found or empty in Genesis_Command.md."
    exit 1
fi

echo "Validating content of Section 3.9..."

# 1. Check for "phases 2.1-2.14" reference in the opening paragraph
if ! echo "$SECTION_3_9_CONTENT" | grep -q "phases 2.1-2.14"; then
    echo "  - FAIL: 'phases 2.1-2.14' reference not found in opening paragraph."
    VALIDATION_FAIL=1
else
    echo "  - PASS: 'phases 2.1-2.14' reference found."
fi

# 2. Check for presence of all new infrastructure tasks (2.5, 2.9-2.14)
REQUIRED_INFRA_TASKS=(
    "2.5: Local Supabase Governance Integration"
    "2.9: Framework Adoption Guide & Training Materials"
    "2.10: Governance Enforcement Hooks & Automation Protocols"
    "2.11: Data Migration & Rollback Framework"
    "2.12: Disaster Recovery & BCP Implementation"
    "2.13: Security & Threat Management Framework"
    "2.14: Testing Infrastructure & Automation Environment"
)
for task in "${REQUIRED_INFRA_TASKS[@]}"; do
    if ! echo "$SECTION_3_9_CONTENT" | grep -q "$task"; then
        echo "  - FAIL: Required infrastructure task '$task' not found."
        VALIDATION_FAIL=1
    else
        echo "  - PASS: Required infrastructure task '$task' found."
    fi
done

# 3. Check for "Gate Linkage Rules for Infrastructure Tasks" heading and specific rules (1-7)
if ! echo "$SECTION_3_9_CONTENT" | grep -q "Gate Linkage Rules for Infrastructure Tasks"; then
    echo "  - FAIL: 'Gate Linkage Rules for Infrastructure Tasks' heading not found."
    VALIDATION_FAIL=1
else
    echo "  - PASS: 'Gate Linkage Rules for Infrastructure Tasks' heading found."
    # Check for the presence of numbered rules (1-7) in the format "1.  "
    for i in {1..7}; do
        if ! echo "$SECTION_3_9_CONTENT" | grep -q "^[ ]*${i}\.[ ]"; then
            echo "  - FAIL: Gate Linkage Rule $i not found or improperly formatted."
            VALIDATION_FAIL=1
        else
            echo "  - PASS: Gate Linkage Rule $i found."
        fi
    done
fi

# Final check for "Test" and "Validate" requirement within rules (Rule 6)
if ! echo "$SECTION_3_9_CONTENT" | grep -q "End with \*\*Test\*\* and \*\*Validate\*\* subtasks per governance requirements"; then
    echo "  - FAIL: Specific 'Test and Validate' requirement (Rule 6) not explicitly found."
    VALIDATION_FAIL=1
else
    echo "  - PASS: Specific 'Test and Validate' requirement found (Rule 6)."
fi


if [ "$VALIDATION_FAIL" == "1" ]; then
    echo "--- R1.1.validate: FAILED ---"
    exit 1
else
    echo "--- R1.1.validate: PASSED ---"
    exit 0
fi