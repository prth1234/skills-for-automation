#!/usr/bin/env zsh
# Install or reload an on-demand launchd WatchPaths agent for a macOS Shortcut trigger.
# Usage: install_trigger_agent.sh <label> <trigger_file> <executable> [args...]

set -euo pipefail

if [[ $# -lt 3 ]]; then
  echo "Usage: $0 <label> <trigger_file> <executable> [args...]" >&2
  exit 1
fi

LABEL="$1"
TRIGGER_FILE="$2"
shift 2

PLIST_DIR="$HOME/Library/LaunchAgents"
PLIST_PATH="$PLIST_DIR/${LABEL}.plist"
LOG_PATH="$HOME/${LABEL}.log"

mkdir -p "$PLIST_DIR"

{
  cat <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>${LABEL}</string>
  <key>ProgramArguments</key>
  <array>
EOF
  for arg in "$@"; do
    printf '    <string>%s</string>\n' "$arg"
  done
  cat <<EOF
  </array>
  <key>WatchPaths</key>
  <array>
    <string>${TRIGGER_FILE}</string>
  </array>
  <key>RunAtLoad</key>
  <false/>
  <key>StandardOutPath</key>
  <string>${LOG_PATH}</string>
  <key>StandardErrorPath</key>
  <string>${LOG_PATH}</string>
</dict>
</plist>
EOF
} > "$PLIST_PATH"

launchctl unload "$PLIST_PATH" 2>/dev/null || true
launchctl load "$PLIST_PATH"

echo "Installed and loaded: $PLIST_PATH"
echo "Trigger file: $TRIGGER_FILE"
echo "Log file: $LOG_PATH"
