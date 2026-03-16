#!/bin/bash

LOG_FILE="/var/log/auth.log"


echo "--- Brute Force Attack Analysis ---"

if [[ ! -f $LOG_FILE ]]; then
    echo "Log file not found"
    exit 1
fi

echo "Total Failed Login Attempts:"
grep "Failed password" $LOG_FILE | wc -l

echo "Top Attacking IP Addresses:"
grep "Failed password" $LOG_FILE | awk '{print $(NF)}' | sort | uniq -c | sort -nr | head

echo "Attempts Per IP:"
grep "Failed password" $LOG_FILE | awk '{print $(NF)}' | sort | uniq -c | sort -nr


echo "Analysis Completed."
