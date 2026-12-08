#!/bin/bash
set -e

# ==========================================
# Entrypoint para Nessus Clean Engine
# ==========================================

echo "Starting Tenable Nessus Clean Engine..."

# Asegurarse de que el directorio de logs existe
mkdir -p /opt/nessus/var/nessus/logs

# Iniciar el servicio de Nessus en primer plano
# nessus-service es el ejecutable que mantiene el proceso vivo
exec /opt/nessus/sbin/nessus-service
