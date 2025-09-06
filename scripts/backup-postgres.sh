#!/bin/bash

# Configuration
BACKUP_DIR="/backup"
DATE=$(date +%Y%m%d_%H%M%S)
RETENTION_DAYS=7

# Créer le répertoire de backup s'il n'existe pas
mkdir -p $BACKUP_DIR

# Fonction de logging
log() {
    echo "$(date +'%Y-%m-%d %H:%M:%S') - $1" >> /var/log/backup.log
}

# Backup de la base de données
log "Début du backup de la base de données Odoo"

docker exec odoo_postgres pg_dump -U odoo -F c -b -f /backup/backup_$DATE.dump postgres

if [ $? -eq 0 ]; then
    log "Backup créé avec succès: backup_$DATE.dump"
else
    log "Erreur lors de la création du backup"
    exit 1
fi

# Rotation des backups
find $BACKUP_DIR -name "*.dump" -mtime +$RETENTION_DAYS -delete
log "Rotation des backups effectuée (conservation: $RETENTION_DAYS jours)"

# Synchronisation avec cloud (optionnel)
# aws s3 sync $BACKUP_DIR s3://votre-bucket/odoo-backups/

log "Sauvegarde terminée avec succès"