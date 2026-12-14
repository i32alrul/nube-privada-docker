@echo off
echo Iniciando copia de seguridad automatizada de Nextcloud...
docker compose exec --user www-data app php occ maintenance:mode --on
docker compose exec -T db sh -c "MYSQL_PWD=$MYSQL_PASSWORD exec mysqldump -u nextcloud nextcloud" > backups\nextcloud_db.sql
docker compose cp app:/var/www/html/data ./backups/nextcloud_data_backup
docker compose exec --user www-data app php occ maintenance:mode --off
echo Copia de seguridad completada con exito.
pause