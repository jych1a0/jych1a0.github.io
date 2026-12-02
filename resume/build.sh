#!/usr/bin/env bash
# Regenerate JYC_Resume.pdf from resume/resume.html using Windows Edge (WSL).
set -euo pipefail
cd "$(dirname "$0")/.."
EDGE="/mnt/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"
SRC=$(wslpath -w "$PWD/resume/resume.html")
OUT=$(wslpath -w "$PWD/JYC_Resume.pdf")
"$EDGE" --headless=new --disable-gpu --no-pdf-header-footer --print-to-pdf="$OUT" "file:///${SRC//\\//}" 2>/dev/null
echo "Wrote JYC_Resume.pdf"
