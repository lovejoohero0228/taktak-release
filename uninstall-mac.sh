#!/bin/bash
# 꾹꾹이 (Kkukkuki) uninstaller for macOS.  Usage:  curl -fsSL <url-of-this-file> | bash
main() {
  local home="${HOME:?}" app dir
  pkill -x taktak 2>/dev/null && sleep 1
  # TakTak.app is the old name.
  for app in "$home/Applications/꾹꾹이.app" "$home/Applications/TakTak.app" "/Applications/꾹꾹이.app" "/Applications/TakTak.app"; do
    if [ -x "$app/Contents/MacOS/taktak" ]; then rm -rf "$app"; fi
  done
  for dir in "Application Support" Caches WebKit; do
    rm -rf "$home/Library/$dir/com.taktak.desktop"
  done
  # Forget the Input Monitoring permission.
  tccutil reset ListenEvent com.taktak.desktop >/dev/null 2>&1
  echo "꾹꾹이를 지웠어요."
}

main
