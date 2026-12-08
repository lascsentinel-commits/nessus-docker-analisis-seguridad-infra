# 🛠️ Nessus Clean Engine: Guía Técnica de Despliegue

Esta guía detalla cómo construir, ejecutar y publicar la imagen de **Nessus Clean Engine**. Optimizada para ser una instalación virgen, eficiente y sin configuraciones previas.

---

## 1. Construcción de la Imagen
Asegúrate de tener el archivo `.deb` de Nessus en el directorio raíz.

```bash
# Construir la imagen localmente
docker build -t nessus-clean:latest .
```

## 2. Ejecución Optimizada (Recomendado)
Para un rendimiento máximo y capacidades de escaneo completas, se recomienda usar `--network host` y almacenamiento externo o temporal.

### Opción A: Máximo Rendimiento (Recomendado para Escaneos)
Usa `--network host` para evitar el NAT de Docker y permitir que Nessus vea la red real. Usamos `tmpfs` para que los datos temporales no pesen en el disco del contenedor.

```bash
docker run -d \
  --name nessus-clean \
  --network host \
  --mount type=tmpfs,destination=/opt/nessus/var/nessus \
  nessus-clean:latest
```

### Opción B: Persistencia de Datos
Si necesitas que la configuración y los reportes sobrevivan al reinicio del contenedor:

```bash
docker run -d \
  --name nessus-clean \
  --network host \
  -v nessus_data:/opt/nessus/var/nessus \
  nessus-clean:latest
```

## 3. Publicación en Docker Hub
Sigue estos pasos para subir tu imagen al registro público.

```bash
# 1. Login
docker login -u TU_USUARIO

# 2. Etiquetado (Tagging)
docker tag nessus-clean:latest TU_USUARIO/nessus-clean:latest
docker tag nessus-clean:latest TU_USUARIO/nessus-clean:10.12.0

# 3. Subida (Push)
docker push TU_USUARIO/nessus-clean:latest
docker push TU_USUARIO/nessus-clean:10.12.0
```

---

## 📝 Notas de Post-Instalación
1. Accede vía Web: `https://localhost:8834` (o la IP de tu servidor).
2. Sigue el asistente de Tenable para activar tu licencia y crear el primer usuario.
3. El contenedor está diseñado para ser **Clean**, por lo que no contiene credenciales por defecto.
