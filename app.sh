#!/usr/bin/env bash
# app.sh - prints app version, host details and 3 system info items
set -e

APP_VERSION="${APP_VERSION:-1.0.0}"

echo "===== week3-cicd-demo ====="
echo "Version    : ${APP_VERSION}"
echo "Hostname   : $(hostname)"
echo "Date       : $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "--- System info ---"
echo "Kernel     : $(uname -sr)"
echo "CPU cores  : $(nproc)"
echo "Memory     : $(free -h | awk '/^Mem:/ {print $3 " used / " $2 " total"}')"
echo "Disk (/)   : $(df -h / | awk 'NR==2 {print $3 " used / " $2 " (" $5 ")"}')"
