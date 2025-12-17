#!/bin/bash

# =========================
# System Resource Report
# =========================

# Define variables for file paths and date
REPORT_DIR="./reports"
# Get current date in Year-Month-Day_Hour-Minute-Second format
TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
REPORT_FILE="$REPORT_DIR/system_report_$TIMESTAMP.txt"

# Create the directory if it does not exist (-p avoids error if exists)
mkdir -p "$REPORT_DIR"

# Initialize file: '>' creates a new file (or overwrites existing)
echo "===================================" > "$REPORT_FILE"
echo " SYSTEM RESOURCE REPORT" >> "$REPORT_FILE"
# '>>' appends text to the end of the file
echo " Generated on: $(date)" >> "$REPORT_FILE"
echo "===================================" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# -------------------------
# CPU INFORMATION
# -------------------------
echo "CPU USAGE" >> "$REPORT_FILE"
echo "-------------------------" >> "$REPORT_FILE"

# Extract load average from /proc/loadavg (prints columns 1, 2, and 3)
LOAD_AVG=$(cat /proc/loadavg | awk '{print $1, $2, $3}')
# Get number of processing units available
CPU_CORES=$(nproc)

echo "CPU Cores: $CPU_CORES" >> "$REPORT_FILE"
echo "Load Average (1m, 5m, 15m): $LOAD_AVG" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "Top 5 CPU-consuming processes:" >> "$REPORT_FILE"
# ps command: lists processes
# -e: select all processes
# -o: output format (pid, command name, cpu percentage)
# --sort=-%cpu: sort by CPU usage descending
# head -n 6: show only the top 6 lines (header + 5 processes)
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6 >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# -------------------------
# MEMORY INFORMATION
# -------------------------
echo "MEMORY USAGE" >> "$REPORT_FILE"
echo "-------------------------" >> "$REPORT_FILE"

# Extract specific lines from /proc/meminfo and print the 2nd column
MEM_TOTAL=$(grep MemTotal /proc/meminfo | awk '{print $2}')
MEM_FREE=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
SWAP_TOTAL=$(grep SwapTotal /proc/meminfo | awk '{print $2}')
SWAP_FREE=$(grep SwapFree /proc/meminfo | awk '{print $2}')

# Convert KB to MB by dividing by 1024 inside $((...)) arithmetic block
echo "Total Memory: $((MEM_TOTAL / 1024)) MB" >> "$REPORT_FILE"
echo "Available Memory: $((MEM_FREE / 1024)) MB" >> "$REPORT_FILE"
echo "Swap Total: $((SWAP_TOTAL / 1024)) MB" >> "$REPORT_FILE"
echo "Swap Free: $((SWAP_FREE / 1024)) MB" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "Top 5 Memory-consuming processes:" >> "$REPORT_FILE"
# Same ps command, but sorting by memory (%mem)
ps -eo pid,comm,%mem --sort=-%mem | head -n 6 >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# -------------------------
# DISK INFORMATION
# -------------------------
echo "DISK USAGE" >> "$REPORT_FILE"
echo "-------------------------" >> "$REPORT_FILE"

# df -h: display disk space in "human-readable" format (GB/MB)
df -h >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# -------------------------
# SUMMARY
# -------------------------
echo "SUMMARY" >> "$REPORT_FILE"
echo "-------------------------" >> "$REPORT_FILE"

echo "Report successfully generated." >> "$REPORT_FILE"
echo "Location: $REPORT_FILE" >> "$REPORT_FILE"

# Print final confirmation to the terminal
echo ""
echo "System report generated:"
echo "$REPORT_FILE"