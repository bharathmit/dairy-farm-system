#!/usr/bin/env bash
# Dumps farm data (public) and logins (auth), checks the dump, and encrypts it.
# Needs: BACKUP_DB_URL, BACKUP_PASSPHRASE, pg_dump 17+, gpg.   Usage: backup.sh <output-file.gpg>
set -euo pipefail
umask 077

out="${1:?Usage: backup.sh <output-file.gpg>}"
: "${BACKUP_DB_URL:?BACKUP_DB_URL is not set}"
: "${BACKUP_PASSPHRASE:?BACKUP_PASSPHRASE is not set}"
[ "${#BACKUP_PASSPHRASE}" -ge 24 ] || { echo "BACKUP_PASSPHRASE must be at least 24 characters." >&2; exit 1; }

dump="$(mktemp)"
list="$(mktemp)"
trap 'rm -f "$dump" "$list"' EXIT

pg_dump "$BACKUP_DB_URL" --format=custom --schema=public --schema=auth --no-owner --no-privileges --file="$dump"

# A dump without the key tables is a failed backup.
pg_restore --list "$dump" > "$list"
for table in "public animal" "public production_record" "public finance_entry" "auth users"; do
    grep -q "TABLE DATA $table " "$list" || { echo "Backup is missing table: $table" >&2; exit 1; }
done

gpg --batch --yes --pinentry-mode loopback --passphrase-fd 3 \
    --symmetric --cipher-algo AES256 --output "$out" "$dump" 3<<<"$BACKUP_PASSPHRASE"
echo "Encrypted backup ready: $(du -h "$out" | cut -f1)"
