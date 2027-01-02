#!/usr/bin/env bash
# Plannix installer for macOS and Debian-based Linux desktops.
# Run as a normal user. Only the native installer needs administrator rights.
set -euo pipefail

fail() {
  printf 'Plannix: %s\n' "$*" >&2
  exit 1
}

select_package() {
  system=$(uname -s)
  machine=$(uname -m)
  case "$system" in
    Darwin)
      # A Terminal running under Rosetta may report x86_64 on an Apple chip.
      if [[ "$machine" = arm64 || "$(sysctl -n hw.optional.arm64 2>/dev/null || true)" = 1 ]]; then
        file=Plannix-macOS-arm64.pkg
      elif [[ "$machine" = x86_64 ]]; then
        file=Plannix-macOS-x64.pkg
      else
        fail "Unsupported Mac architecture: $machine"
      fi
      ;;
    Linux)
      [[ "$machine" = x86_64 ]] || fail "The Linux installer requires x86_64."
      command -v apt-get >/dev/null && command -v dpkg >/dev/null ||
        fail "Use a Debian-based desktop with APT."
      [[ "$(dpkg --print-architecture)" = amd64 ]] || fail "The Debian package requires amd64."
      file=Plannix-linux-amd64.deb
      ;;
    *) fail "Supported systems are macOS and Debian-based Linux." ;;
  esac
}

download() {
  curl --proto '=https' --proto-redir '=https' --retry 3 -fsSL "$base/$1" -o "$work/$1"
}

install_plannix() {
  select_package
  [[ "$EUID" != 0 ]] || fail "Run this command as your normal desktop user."
  command -v sudo >/dev/null || fail "Administrator access with sudo is required."
  if pgrep -x Plannix >/dev/null 2>&1; then
    fail "Save your work, close Plannix and run this command again."
  fi
  base=https://github.com/Islamatef100/Plannix/releases/latest/download
  work=$(mktemp -d /tmp/plannix.XXXXXXXX)
  trap 'rm -f "$work/SHA256SUMS.txt" "$work/$file"; rmdir "$work"' EXIT
  printf 'Downloading %s...\n' "$file"
  download SHA256SUMS.txt
  expected=$(tr -d '\r' < "$work/SHA256SUMS.txt" | awk -v name="$file" '$2 == name && NF == 2 { print $1 }')
  [[ "$expected" =~ ^[a-f0-9]{64}$ ]] || fail "Missing or ambiguous checksum for $file."
  download "$file"
  if [[ "$system" = Darwin ]]; then
    actual=$(shasum -a 256 "$work/$file")
  else
    actual=$(sha256sum "$work/$file")
  fi
  [[ "${actual%% *}" = "$expected" ]] || fail "Checksum mismatch. Installation stopped."
  printf 'SHA-256 verified. Your system may ask for your password.\n'
  if [[ "$system" = Darwin ]]; then
    sudo /usr/sbin/installer -pkg "$work/$file" -target /
  else
    if [[ -t 1 ]]; then
      sudo apt-get install "$work/$file" </dev/tty
    else
      sudo apt-get install "$work/$file" </dev/null
    fi
  fi
  printf 'Plannix installed. Open it from Applications.\n'
}

install_plannix
