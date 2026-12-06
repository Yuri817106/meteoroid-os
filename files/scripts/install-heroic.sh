#!/usr/bin/env bash
set -oue pipefail

WORKDIR=$(mktemp -d)
trap 'rm -rf "$WORKDIR"' EXIT

curl -fsSL -o "$WORKDIR/RPM-GPG-KEY-heroic.asc" \
  https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/latest/download/RPM-GPG-KEY-heroic.asc
rpm --import "$WORKDIR/RPM-GPG-KEY-heroic.asc"

RPM_URL=$(curl -fsSL https://api.github.com/repos/Heroic-Games-Launcher/HeroicGamesLauncher/releases/latest \
  | jq -r '.assets[] | select(.name | test("x86_64\\.rpm$")) | .browser_download_url' \
  | head -n1)

curl -fsSL -o "$WORKDIR/heroic.rpm" "$RPM_URL"

CHECK_OUTPUT=$(rpm --checksig "$WORKDIR/heroic.rpm" 2>&1) || {
  echo "Heroic RPM signature verification failed: $CHECK_OUTPUT"
  exit 1
}
echo "$CHECK_OUTPUT"

if echo "$CHECK_OUTPUT" | grep -Eqi 'NOKEY|MISSING|BAD|NOT OK'; then
  echo "Heroic RPM signature is not trusted."
  exit 1
fi

dnf install -y "$WORKDIR/heroic.rpm"

if [ -d /var/opt/Heroic ]; then
  mkdir -p /usr/lib/opt
  mv /var/opt/Heroic /usr/lib/opt/Heroic
  echo "L+ /var/opt/Heroic - - - - /usr/lib/opt/Heroic" > /usr/lib/tmpfiles.d/heroic-optfix.conf
fi