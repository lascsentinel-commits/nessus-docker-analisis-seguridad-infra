# Reflexión Técnica - Persistencia y Gestión de Datos

Este documento analiza las decisiones arquitectónicas tomadas durante el despliegue de Nessus en Docker.

## Diferencia Física - Named Volume vs. Bind Mount

En un sistema Linux (o cualquier SO con Docker), la ubicación física en el disco varía significativamente:

- **Named Volume** - `nessus_data`
    - **Ubicación** Generalmente se encuentra en `/var/lib/docker/volumes/nessus_data/_data`.
    - **Gestión** Es un área del disco "propiedad" de Docker. El usuario no debería manipular estos archivos directamente desde el host.
- **Bind Mount** - `./logs`
    - **Ubicación** Es una ruta absoluta o relativa definida por el usuario (en este caso, la carpeta `logs/` dentro del directorio del proyecto).
    - **Gestión** El Host tiene control total. Los archivos son visibles y editables directamente por cualquier herramienta del sistema operativo.

## Justificación de la Estrategia Dual

| Componente | Tipo de Persistencia | Razón Técnica |
| :--- | :--- | :--- |
| **Plugins y DB** | **Named Volume** | **Rendimiento y Abstracción.** Los plugins de Nessus son miles de archivos pequeños. Docker gestiona los volúmenes de forma que el rendimiento de I/O es superior al de los bind mounts, además de evitar problemas de permisos de usuario entre el host y el contenedor. |
| **Logs** | **Bind Mount** | **Visibilidad y Auditoría.** Los logs deben ser consumidos por el administrador o por un SIEM como Splunk o ELK que corra en el host. El Bind Mount permite que estas herramientas lean los archivos en tiempo real sin entrar al contenedor. |

## Pasos para la Migración

Si el servidor Host falla, para migrar los datos a uno nuevo se debe:

1. **Respaldar el Volumen Nombrado**
   ```bash
   docker run --rm -v nessus_data:/volume -v $(pwd):/backup debian:bookworm-slim tar cvf /backup/nessus_backup.tar /volume
   ```
2. **Transferir los archivos** - Mover `nessus_backup.tar`, `docker-compose.yml` y la carpeta `logs/` al nuevo servidor.
3. **Restaurar en el nuevo Host**
   ```bash
   docker volume create nessus_data
   docker run --rm -v nessus_data:/volume -v $(pwd):/backup debian:bookworm-slim tar xvf /backup/nessus_backup.tar -C /
   ```
4. **Levantar el servicio** - `docker compose up -d`.
