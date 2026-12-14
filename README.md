# Nube privada basada en contenedores

Trabajo Fin de Grado (en desarrollo): diseño, despliegue y aseguramiento de una infraestructura de almacenamiento en la nube privada y trabajo colaborativo basada en contenedores.

## Servicios

| Servicio | Función | Puertos |
|---|---|---|
| Nextcloud | Almacenamiento y trabajo colaborativo | a través del proxy |
| MariaDB 10.6 | Base de datos de Nextcloud | interno |
| Nginx Proxy Manager | Proxy inverso y certificados | 80, 443, 81 (panel) |
| Uptime Kuma | Monitorización | 3001 |
| wg-easy (WireGuard) | Acceso remoto por VPN | 51820/udp, 51821 (panel) |

## Puesta en marcha

1. Copia `.env.example` como `.env` y pon tus contraseñas.
2. Arranca los servicios:

   ```
   docker compose up -d
   ```

## Copias de seguridad

- `backup_automatico.bat`: activa el modo mantenimiento y guarda la base de datos y los datos en `backups/`.
- `restaurar_backup.bat`: restaura la copia guardada.

Las claves, los certificados, la configuración de la VPN y las copias de seguridad no se incluyen en el repositorio.
