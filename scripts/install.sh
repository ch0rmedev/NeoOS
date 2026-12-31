#!/usr/bin/env bash
set -Eeuo pipefail

DRY_RUN=0
if [[ "${1:-}" == "--dry-run" ]]; then DRY_RUN=1; fi
log(){ printf '[NeoOS] %s\n' "$*"; }
run(){ if (( DRY_RUN )); then printf '[dry-run]'; printf ' %q' "$@"; printf '\n'; else "$@"; fi; }

if [[ $EUID -ne 0 ]]; then
  echo "Run with sudo: sudo ./install.sh [--dry-run]" >&2
  exit 1
fi
if ! command -v dnf >/dev/null 2>&1; then
  echo "NeoOS currently targets Fedora installed through Aurora Silicon. No changes made." >&2
  exit 2
fi
if [[ "$(uname -m)" != "aarch64" ]]; then
  log "Warning: this is not an aarch64 system; hardware behavior is not validated."
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGES="$ROOT/packages/packages.txt"
[[ -f "$PACKAGES" ]] || { echo "Missing packages/packages.txt" >&2; exit 3; }
mapfile -t PKGS < <(grep -Ev '^[[:space:]]*(#|$)' "$PACKAGES")
log "Installing ${#PKGS[@]} Fedora packages."
log "No partitioning, bootloader changes, firmware flashing, or macOS modifications will be performed."
run dnf install -y "${PKGS[@]}"

if command -v flatpak >/dev/null 2>&1; then
  run flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
fi
if command -v dconf >/dev/null 2>&1 && [[ -f "$ROOT/config/dconf.ini" ]]; then
  run install -D -m 0644 "$ROOT/config/dconf.ini" /etc/dconf/db/local.d/00-neoos
  run dconf update
fi
log "NeoOS desktop customization installed. Log out and back in."
log "Enable the dock and other optional extensions in GNOME Extensions."
