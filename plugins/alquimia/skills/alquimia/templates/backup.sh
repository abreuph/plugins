#!/bin/sh
# Backup diário do PostgreSQL em container. Ajuste APP, APP_USER e APP_DB.
set -eu
APP_DIR=/opt/APP
BACKUP_DIR=/opt/backups
cd "$APP_DIR"
mkdir -p "$BACKUP_DIR"
docker compose -f compose.prod.yaml exec -T postgres pg_dump -U APP_USER APP_DB | gzip > "$BACKUP_DIR/APP-$(date +%F).sql.gz"
find "$BACKUP_DIR" -name 'APP-*.sql.gz' -mtime +14 -delete
