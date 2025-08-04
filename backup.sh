#!/bin/bash
set -e

# Variables de entorno
DB_HOST="$DB_HOST"
DB_PORT="$DB_PORT"
DB_USER="$DB_USER"
DB_NAME="$DB_NAME"
PGPASSWORD="$DB_PASSWORD"

# Nombre del archivo de backup
BACKUP_FILE="backup-$(date +%Y-%m-%d_%H-%M-%S).sql"

# Dump de la base de datos
pg_dump -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -F c -f $BACKUP_FILE

# Subida a Google Drive con rclone
rclone copy $BACKUP_FILE drive:/AivenBackups

# Limpieza
rm $BACKUP_FILE
ç