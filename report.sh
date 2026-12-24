#!/bin/bash

# Log report script
file="app.log"

echo "===== Log Report ====="
echo "File checked: $file"

total=$(wc -l < $file)
errors=$(grep -c "ERROR" $file)
warnings=$(grep -c "WARNING" $file)

echo "Total lines: $total"
echo "Errors: $errors"
echo "Warnings: $warnings"

echo "----- Error details -----"
grep "ERROR" $file
