#!/bin/bash

#Directory containing logs
LOG_DIR = "/var/log"
REPORT = "log_cleaner_report.txt"

#Start log
echo "Log Cleaner Report - $(date)" > "$REPORT"
echo "=================================" >> "$REPORT"

#Find and delete old logs 
find "$LOG_DIR" -type f -name "*.log" -mtime +7 -print -delete >> "$REPORT"

#Compress large logs 
find "$LOG_DIR" -type f -name "*.log" -size +5M -exec gzip {} \; -print >> "$REPORT"

echo "Log cleanup completed.Report saved in $REPORT"
