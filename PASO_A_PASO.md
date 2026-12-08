# 🚀 Guía de Misión: Paso a Paso del Desarrollador

Este archivo es tu hoja de ruta personal para construir y publicar la imagen de Nessus.

## Fase 1: Preparación
1. Asegúrate de tener el archivo `Nessus-10.12.0-debian10_amd64.deb` en esta carpeta.
2. Crea la carpeta de logs local:
   ```bash
   mkdir -p logs
   ```

## Fase 2: Construcción de la Imagen
1. Ejecuta el comando de construcción:
   ```bash
   docker compose build
   ```
2. Verifica que la imagen se creó correctamente:
   ```bash
   docker images | grep nessus_image
   ```

## Fase 3: Publicación en Docker Hub
1. **Login:** Inicia sesión con tu usuario y tu Personal Access Token (PAT):
   ```bash
   docker login -u dhan1089
   ```
2. **Etiquetado:** Dale nombre a la versión (puedes usar la 4.3.1 o la que prefieras):
   ```bash
   docker tag nessus_image:latest dhan1089/nessus-app:4.3.1
   docker tag nessus_image:latest dhan1089/nessus-app:latest
   ```
3. **Subida:** Envía la imagen al repositorio público:
   ```bash
   docker push dhan1089/nessus-app:4.3.1
   docker push dhan1089/nessus-app:latest
   ```

## Fase 4: Verificación Final
1. Borra la imagen local para probar la descarga:
   ```bash
   docker rmi nessus_image:latest
   ```
2. Intenta levantar el sistema usando el archivo de producción para ver si descarga la imagen de tu Docker Hub:
   ```bash
   docker compose -f docker-compose.prod.yml up -d
   ```
