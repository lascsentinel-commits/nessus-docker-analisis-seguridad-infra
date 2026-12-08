# ==========================================
# Nessus Clean Engine - Dockerfile
# ==========================================
FROM debian:bookworm-slim

LABEL maintainer="Dhani Amit Elgueta Ríos - [dhanielgueta2000@gmail.com]"
LABEL version="5.0.0"
LABEL description="Tenable Nessus Clean Engine - Virgin Installation"

# Configuración de variables de entorno
ENV DEBIAN_FRONTEND=noninteractive \
    NESSUS_VERSION="10.12.0" \
    NESSUS_PACKAGE="Nessus-${NESSUS_VERSION}-debian10_amd64.deb"

# Copiamos el instalador y el script de inicio
COPY ${NESSUS_PACKAGE} /tmp/nessus.deb
COPY entrypoint.sh /usr/local/bin/entrypoint.sh

# Instalación y limpieza en una sola capa
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    tzdata \
    procps && \
    dpkg -i /tmp/nessus.deb && \
    chmod +x /usr/local/bin/entrypoint.sh && \
    # Limpieza total para mantener la imagen ligera
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/nessus.deb /opt/nessus/var/nessus/logs/*

# Nessus Clean Engine no requiere volúmenes pre-declarados para permitir flexibilidad (tmpfs/bind)
# pero exponemos el puerto por defecto.
EXPOSE 8834

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

