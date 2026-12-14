@echo off
echo Iniciando protocolo de recuperacion ante desastres...
docker compose exec --user www-data app php occ maintenance:mode --on
docker compose exec -T db sh -c "MYSQL_PWD=$MYSQL_PASSWORD exec mysql -u nextcloud nextcloud" < backups\nextcloud_db.sql
docker compose cp ./backups/nextcloud_data_backup/. app:/var/www/html/data
docker compose exec app chown -R www-data:www-data /var/www/html/data
docker compose exec --user www-data app php occ maintenance:mode --off
echo Sistema restaurado con exito.
pause