#!/usr/bin/env python3

import re
import sys
from pathlib import Path

INPUT_PATH = Path("genesis_project_build/Genesis/Genesis_POAM.md")
OUTPUT_PATH = Path("genesis_project_build/Genesis/Genesis_POAM_Tasks_Structured.md")

HEADER = """# Genesis POAM - Structured Task List for Supabase Database

**Auto-generated from Genesis_POAM.md — DO NOT EDIT MANUALLY**
| Task ID | Parent ID | Phase | Gate | Description | Status | Owner | Source |
|---------|-----------|-------|------|-------------|--------|-------|--------|
"""

def extract_gate(line):
    match = re.search(r"Gate\s+(\d)", line)
    return f"Gate {match.group(1)}" if match else None

def extract_task_block(line):
    match = re.search(r"Task\s+([\d\.]+):\s+(.*)", line)
    return (match.group(1), match.group(2)) if match else (None, None)

def extract_status_owner(line):
    status_match = re.search(r"\*\*Status:\*\*\s+(.*?)\s+\|", line)
    owner_match = re.search(r"\*\*Owner:\*\*\s+(.*?)\s+\|", line)
    return (status_match.group(1).strip() if status_match else "Unknown",
            owner_match.group(1).strip() if owner_match else "Unknown")

def extract_source(line):
    match = re.search(r"\*\*Source:\*\*\s+(.*)", line)
    return match.group(1).strip() if match else "Unknown"

def get_parent_id(task_id):
    return ".".join(task_id.split(".")[:-1]) if "." in task_id else None

def write_output(task_list):
    with open(OUTPUT_PATH, "w") as f:
        f.write(HEADER)
        for t in task_list:
            f.write(f"| {t['task_id']} | {t['parent_id'] or ''} | {t['phase']} | {t['gate']} | "
                    f"{t['desc']} | {t['status']} | {t['owner']} | {t['source']} |\n")
    print(f"✅ Updated structured POAM: {OUTPUT_PATH}")

def main():
    if not INPUT_PATH.exists():
        sys.exit("❌ Genesis_POAM.md not found")

    with open(INPUT_PATH, "r") as f:
        lines = f.readlines()

    current_gate = None
    task_list = []

    for i, line in enumerate(lines):
        gate = extract_gate(line)
        if gate:
            current_gate = gate

        task_id, desc = extract_task_block(line)
        if task_id:
            phase = task_id.split(".")[0]
            parent_id = get_parent_id(task_id)

            # Look ahead a few lines for metadata
            status, owner, source = "Unknown", "Unknown", "Unknown"
            for j in range(i+1, min(i+10, len(lines))):
                s, o = extract_status_owner(lines[j])
                if s != "Unknown": status = s
                if o != "Unknown": owner = o
                if "**Source:**" in lines[j]: source = extract_source(lines[j])
                if status != "Unknown" and owner != "Unknown" and source != "Unknown":
                    break

            task_list.append({
                "task_id": task_id,
                "parent_id": parent_id,
                "phase": phase,
                "gate": current_gate or "Unspecified",
                "desc": desc,
                "status": status,
                "owner": owner,
                "source": source
            })

    write_output(task_list)

if __name__ == "__main__":
    main()