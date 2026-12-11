#!/bin/bash
# Shebang: tells the system to execute this script using the Bash shell

echo "System Triage Report"
# Prints 

echo "Date:"
# Prints date
date
# Displays the current system date and time

echo "Disk Usage:"
# Prints
df -h
# Displays filesystem disk space usage in human-readable format (works best in Linux)

echo "Logged in users:"
# Prints 
who
# Lists users currently logged into the system (only works in Linux)

echo "Kernel information:"
# Prints 
uname -a
# Displays all system information (-a), including kernel name, hostname, kernel version, and architecture #Obviously is different in Kali Linux vs Windows VS Code

echo "Recent authentication failures (if auth.log is present):"
# Prints
grep "Failed password" auth.log | tail -n 10
# Searches auth.log for lines containing "Failed password" and pipes (|) the output to tail to show the last 10 matches
