#!/bin/bash

# Replace the Git log block between ```text ... ``` with the actual git log output

awk '
  BEGIN {
    in_block = 0
    while ((getline line < "gitlog.txt") > 0) {
      log_lines[log_count++] = line
    }
    close("gitlog.txt")
  }

  /^```text$/ {
    print $0
    for (i = 0; i < log_count; i++) {
      print log_lines[i]
    }
    in_block = 1
    next
  }

  in_block && /^```$/ {
    print $0
    in_block = 0
    next
  }

  !in_block {
    print $0
  }
' ProjectTemplateSystem_v1.md > temp.md

# Write log to temporary file to avoid newline issues
git log --pretty=format:"%h %ad | %s" --date=short | head -n 30 > gitlog.txt

# Now that log is saved, move updated markdown into place
mv temp.md ProjectTemplateSystem_v1.md
rm gitlog.txt