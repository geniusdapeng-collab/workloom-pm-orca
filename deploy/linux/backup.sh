#!/usr/bin/env bash
set -euo pipefail

dest="${1:-/var/backups/workloom-pm-orca}"
stamp="$(date -u +%Y%m%dT%H%M%SZ)"
archive="$dest/workloom-pm-orca-$stamp.tar.gz"

install -d -m 0700 -o workloom-pm-orca -g workloom-pm-orca "$dest"
work="$(mktemp -d "${TMPDIR:-/tmp}/workloom-pm-orca-backup.XXXXXX")"
restart=0
if systemctl is-active --quiet workloom-pm-orca.service; then
  systemctl stop workloom-pm-orca.service
  restart=1
fi
cleanup() {
  [[ -d "$work" ]] && rm -rf "$work"
  if [[ "$restart" == 1 ]]; then systemctl start workloom-pm-orca.service || true; fi
}
trap cleanup EXIT

runuser -u postgres -- pg_dump --format=custom --no-owner --no-privileges workloom_pm_orca > "$work/database.dump"
tar -C /var/lib/workloom-pm-orca -czf "$work/data.tar.gz" .
tar -C /etc/workloom-pm-orca -czf "$work/config-hashes.tar.gz" --exclude=runtime.env .
tar -C "$work" -czf "$archive" database.dump data.tar.gz config-hashes.tar.gz
chown workloom-pm-orca:workloom-pm-orca "$archive"
chmod 0600 "$archive"
sha256sum "$archive" > "$archive.sha256"
chown workloom-pm-orca:workloom-pm-orca "$archive.sha256"
chmod 0600 "$archive.sha256"
printf '%s\n' "$archive"
