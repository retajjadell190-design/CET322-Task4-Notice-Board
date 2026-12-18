#!/bin/sh
set -eu
[ "$#" -eq 1 ] || { echo "Usage: ./restore.sh backups/backup.sql" >&2; exit 1; }
[ -s "$1" ] || { echo "Backup file not found or empty." >&2; exit 1; }
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U notice_app -d notice_board < "$1"
echo "Restore completed: $1"
