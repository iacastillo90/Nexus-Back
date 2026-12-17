#!/usr/bin/env bash
# Copia de seguridad diaria de la base de datos de Nexus.
#
# Uso (desde la raíz del repo en el servidor):
#   ./deploy/backup.sh               # guarda en /var/backups/nexus
#   BACKUP_DIR=/otra/ruta ./deploy/backup.sh
#
# Programarla con cron, por ejemplo a las 3:30:
#   30 3 * * * cd /opt/nexus && ./deploy/backup.sh >> /var/log/nexus-backup.log 2>&1
#
# Guarda las copias de los últimos KEEP_DAYS días (14 por defecto).
# Copia también BACKUP_DIR a otro lugar (otro servidor o almacenamiento en la
# nube): una copia en el mismo disco no sirve si el servidor se pierde.
set -euo pipefail

cd "$(dirname "$0")/.."
BACKUP_DIR="${BACKUP_DIR:-/var/backups/nexus}"
KEEP_DAYS="${KEEP_DAYS:-14}"

set -a
# shellcheck disable=SC1091
. ./.env
set +a

mkdir -p "$BACKUP_DIR"
chmod 700 "$BACKUP_DIR"
file="$BACKUP_DIR/nexus-$(date +%Y%m%d-%H%M%S).sql.gz"

# La clave va por variable de entorno, no en la línea de comandos.
docker compose exec -T -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" nexus-db \
  mysqldump -uroot --single-transaction --routines --triggers --set-gtid-purged=OFF "$DB_NAME" \
  | gzip > "$file.tmp"
mv "$file.tmp" "$file"
chmod 600 "$file"

find "$BACKUP_DIR" -name 'nexus-*.sql.gz' -mtime +"$KEEP_DAYS" -delete
echo "$(date -Is) copia lista: $file ($(du -h "$file" | cut -f1))"
