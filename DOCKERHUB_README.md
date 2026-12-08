# Tenable Nessus Clean Engine - Docker Image 🛡️

Esta imagen proporciona una instalación **"Clean Engine" (Virgen)** de Tenable Nessus sobre Debian Slim. Está diseñada específicamente para consultores de seguridad y estudiantes de ingeniería que buscan un entorno de escaneo rápido, ligero y sin configuraciones previas.

## 🚀 Características Principales
- **Zero-Config:** Instalación limpia. Tú activas y configuras al iniciar.
- **Performance:** Optimizada para reducir el consumo de recursos y I/O de disco.
- **Network-First:** Configurada para funcionar nativamente en la red del host.

## 🛠️ Despliegue Rápido (Recomendado)

Para obtener la máxima capacidad de descubrimiento de red (evitando el aislamiento del NAT de Docker), ejecuta el siguiente comando:

```bash
docker run -d \
  --name nessus-clean \
  --network host \
  --mount type=tmpfs,destination=/opt/nessus/var/nessus/logs \
  dhan1089/nessus-app:latest
```

### Explicación de los flags:
- `--network host`: Permite que Nessus vea la red física directamente, esencial para escaneos precisos de vulnerabilidades.
- `--mount type=tmpfs`: Mantiene los logs en la memoria RAM, acelerando el sistema y protegiendo la vida útil de tu disco SSD/HDD.

---

## 🔑 Activación y Licencia
Al ser una instalación limpia, deberás seguir estos pasos tras iniciar el contenedor:
1. Abre tu navegador en `https://localhost:8834`.
2. Selecciona el tipo de producto (Nessus Essentials, Professional, etc.).
3. Introduce tu código de activación (Activation Code) que recibiste de Tenable.
4. Crea tu usuario administrador inicial.

---

## 🔍 Troubleshooting (Resolución de Problemas)

### 1. El puerto 8834 ya está ocupado
Si recibes un error indicando que el puerto `8834` está en uso, verifica si tienes otra instancia de Nessus corriendo en el host:
- **Linux:** `sudo netstat -tulpn | grep 8834` o `sudo lsof -i :8834`
- **Solución:** Detén el servicio local o usa el modo bridge de Docker si no puedes liberar el puerto (aunque perderás visibilidad de red).

### 2. El contenedor se cierra inmediatamente
Verifica los logs para identificar errores de permisos o falta de RAM:
```bash
docker logs nessus-clean
```
*Requisito mínimo recomendado: 4GB de RAM.*

---

## 🎓 Uso Académico
Esta imagen ha sido optimizada para laboratorios de Pentesting y auditorías de red. Se recomienda su uso en entornos controlados.

**Mantenedor:** [Tu Nombre o Usuario]
**Versión de Nessus:** 10.12.0
