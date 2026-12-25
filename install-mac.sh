#!/bin/bash
# 꾹꾹이 (Kkukkuki) installer for macOS.  Usage:  curl -fsSL <url-of-this-file> | bash
set -euo pipefail

main() {
  local url="${TAKTAK_URL:-https://github.com/lovejoohero0228/taktak-release/releases/latest/download/taktak-mac.zip}"
  local dest="${HOME:?}/Applications" old app

  if [ "$(uname -s)" != "Darwin" ] || [ "$(sw_vers -productVersion | cut -d. -f1)" -lt 12 ]; then
    echo "꾹꾹이는 macOS 12 이상에서만 쓸 수 있어요. (윈도우 버전은 아직 없어요)" >&2
    exit 1
  fi
  # Update in place if it was dragged into /Applications from the dmg. (TakTak.app is the old name.)
  for old in "/Applications/꾹꾹이.app" "/Applications/TakTak.app"; do
    if [ -d "$old" ] && [ -w "$old" ]; then dest="/Applications"; fi
  done

  TMP="$(mktemp -d)"
  trap 'rm -rf "${TMP:?}"' EXIT
  echo "꾹꾹이를 설치하고 있어요 ..."
  if ! curl -fsSL "$url" -o "$TMP/taktak-mac.zip"; then
    echo "설치 파일을 내려받지 못했어요. 인터넷 연결을 확인하고 같은 명령을 다시 실행해 주세요." >&2
    exit 1
  fi
  app="$TMP/out/꾹꾹이.app"
  if ! ditto -x -k "$TMP/taktak-mac.zip" "$TMP/out" || ! codesign --verify --deep --strict "$app"; then
    echo "내려받은 파일이 온전하지 않아요. 같은 명령을 다시 실행해 주세요." >&2
    exit 1
  fi

  pkill -x taktak 2>/dev/null && sleep 1 || true
  mkdir -p "$dest"
  # Only ever replace our own app: it must contain the taktak executable.
  for old in "$dest/꾹꾹이.app" "$dest/TakTak.app"; do
    if [ -x "$old/Contents/MacOS/taktak" ]; then mv "$old" "$TMP/old-$(basename "$old")"; fi
  done
  mv "$app" "$dest/꾹꾹이.app"
  open "$dest/꾹꾹이.app"
  echo "설치 끝! 꾹꾹이가 켜졌어요. 화면 위 메뉴 막대에서 발바닥 모양을 찾아보세요."
  echo "처음이라면 캐릭터 위의 [입력 모니터링 켜기]를 누르고 꾹꾹이를 켜 주세요."
}

main
