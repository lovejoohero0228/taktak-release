#!/bin/bash
# TakTak uninstaller for macOS.  Usage:  curl -fsSL <url-of-this-file> | bash
main() {
  pkill -x taktak 2>/dev/null && sleep 1
  for APP in "$HOME/Applications/TakTak.app" "/Applications/TakTak.app"; do
    if [ -x "$APP/Contents/MacOS/taktak" ]; then rm -rf "$APP"; fi
  done
  for DIR in "Application Support" Caches WebKit; do
    rm -rf "$HOME/Library/$DIR/com.taktak.desktop"
  done
  # Forget the Input Monitoring permission.
  tccutil reset ListenEvent com.taktak.desktop >/dev/null 2>&1
  echo "TakTak was removed."
}

main
