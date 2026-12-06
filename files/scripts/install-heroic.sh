#!/usr/bin/env bash
set -oue pipefail

RPM_URL=$(curl -fsSL https://api.github.com/repos/Heroic-Games-Launcher/HeroicGamesLauncher/releases/latest \
  | jq -r '.assets[] | select(.name | test("x86_64\\.rpm$")) | .browser_download_url' \
  | head -n1)

dnf install -y "$RPM_URL"

if [ -d /var/opt/Heroic ]; then
  mkdir -p /usr/lib/opt
  mv /var/opt/Heroic /usr/lib/opt/Heroic
  echo "L+ /var/opt/Heroic - - - - /usr/lib/opt/Heroic" > /usr/lib/tmpfiles.d/heroic-optfix.conf
fi