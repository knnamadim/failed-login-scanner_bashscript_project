# Failed Login Attempts Scanner

A simple Bash script to detect and report failed login attempts on Linux systems. This can be used for security monitoring and auditing purposes.

---

## Features
- Scans the system authentication log (`/var/log/auth.log`) for failed login attempts.
- Generates a simple report with the total number of failed attempts and the current date.
- Easy to run and modify for continuous monitoring.

---

## Prerequisites
- Linux system (tested on Ubuntu/Debian).
- Bash shell.
- Access to `/var/log/auth.log` (may require `sudo`).

---

## Usage

1. **Clone the repository:**

- git clone https://github.com/YOUR_USERNAME/failed-login-scanner.git
cd failed-login-scanner

2. Make the script executable: chmod +x failed_login_scanner.sh
3. Run the script: ./failed_login_scanner.sh
4. Check the report: By default, the report is written to ./loginreport.txt. You can change the path by editing the REPORT_FILE variable in the script.

----
## Example Report

Login Log Analysis Report
--------------------------
Date: 2025-09-10 15:30:22
Failed Login Attempts: 5
