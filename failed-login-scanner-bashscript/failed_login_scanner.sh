#!/bin/bash
# Failed Login Attempts Scanner
# Scans the system auth log for failed login attempts and generates a report.

# -----------------------------
# Configuration
# -----------------------------
LOG_FILE="/var/log/auth.log"           # Path to the log file
REPORT_FILE="./loginreport.txt"        # Path to the output report file
FAILED_LOGIN_PATTERN="Failed password" # Pattern to search for in log file

# -----------------------------
# Functions
# -----------------------------
analyze_login_log() {
    local log_file="$1"
    local report_file="$2"

    # Check if log file exists
    if [[ ! -f "$log_file" ]]; then
        echo "Error: Log file '$log_file' does not exist."
        exit 1
    fi

    # Count failed login attempts
    local failed_login_count
    failed_login_count=$(grep -c "$FAILED_LOGIN_PATTERN" "$log_file")

    # Generate report
    {
        echo "Login Log Analysis Report"
        echo "--------------------------"
        echo "Date: $(date)"
        echo "Failed Login Attempts: $failed_login_count"
    } >> "$report_file"

    echo "Report generated at '$report_file'."
}

# -----------------------------
# Main
# -----------------------------
analyze_login_log "$LOG_FILE" "$REPORT_FILE"
