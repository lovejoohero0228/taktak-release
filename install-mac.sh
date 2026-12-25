#!/bin/bash
# TakTak installer for macOS.  Usage:  curl -fsSL <url-of-this-file> | bash
set -euo pipefail

main() {
  local url="${TAKTAK_URL:-https://github.com/lovejoohero0228/taktak-release/releases/latest/download/taktak-mac.zip}"
  local dest="$HOME/Applications"

  if [ "$(uname -s)" != "Darwin" ] || [ "$(sw_vers -productVersion | cut -d. -f1)" -lt 12 ]; then
    echo "TakTak needs macOS 12 or later." >&2
    exit 1
  fi
  # Update in place if it was dragged into /Applications from the dmg.
  if [ -d "/Applications/TakTak.app" ] && [ -w "/Applications/TakTak.app" ]; then dest="/Applications"; fi

  TMP="$(mktemp -d)"
  trap 'rm -rf "$TMP"' EXIT
  echo "Installing TakTak ..."
  curl -fsSL "$url" -o "$TMP/taktak-mac.zip"
  ditto -x -k "$TMP/taktak-mac.zip" "$TMP/out"
  codesign --verify --deep --strict "$TMP/out/TakTak.app"

  pkill -x taktak 2>/dev/null && sleep 1 || true
  mkdir -p "$dest"
  rm -rf "$dest/TakTak.app"
  mv "$TMP/out/TakTak.app" "$dest/TakTak.app"
  open "$dest/TakTak.app"
  echo "Done. TakTak is in $dest. Look for the paw icon in the menu bar."
  echo "If macOS asks, turn on TakTak in System Settings > Privacy & Security > Input Monitoring."
}

main
