#!/bin/bash
BACKUP_DIR=/var/backups/webapp
TANGGAL=$(date +%Y%m%d-%H%M%S)
mkdir -p "$BACKUP_DIR"
mariadb-dump webapp_db | gzip > "$BACKUP_DIR/webapp_db-$TANGGAL.sql.gz"
find "$BACKUP_DIR" -name "webapp_db-*.sql.gz" -mtime +7 -delete
