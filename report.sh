#!/bin/bash

# Log report script
file="clean.log"

echo "===== Log Report =====" echo "File checked: $file"

total=$(wc -l < $file) 
errors=$(grep -c "ERROR" $file) 
warnings=$(grep -c "WARNING" $file) 
info=$(grep -c "INFO" $file)

echo "Total lines: $total" 
echo "Errors: $errors" 
echo "Warnings: $warnings"
echo "Info: $info"
echo "----- Error details -----"
grep "ERROR" $file

echo "---status---" 
if [ $errors -gt 0 ]; then
	echo "ALERT: $errors errors found. Please check!" 
else
	echo "All good. No errors  found."
fi
