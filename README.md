```
 __   _   _   ____   _____   __   _   _   ____   _   _   _   ____
/  \ | \ | | /  _ \ /  __ \ /  \ | \ | | /  _ \ | \ | | | | /  ___|
|  | |  \| | | | \ | | /  \/ |  | |  \| | | | \ |  \| | | | | |
|  | | . ` | | |_/ / | |    |  | | . ` | | |_/ /| . ` | | | | |_  |
|  | | |\  | |  _ < | |    |  | | |\  | |  _ < | |\  | | | |__| |
|__/ |_| \_| |_| \_\|_|     \__/ |_| \_| |_| \_\|_| \_| |_| \_____|
                                                                      █
        ███╗   ██╗███████╗███████╗███████╗██╗   ██╗███████╗
        ████╗  ██║██╔════╝██╔════╝██╔════╝██║   ██║██╔════╝
        ██╔██╗ ██║█████╗  ███████╗███████╗██║   ██║███████╗
        ██║╚██╗██║██╔══╝  ╚════██║╚════██║██║   ██║╚════██║
        ██║ ╚████║███████╗███████║███████║╚██████╔╝███████║
        ╚═╝  ╚═══╝╚══════╝╚══════╝╚══════╝ ╚═════╝ ╚══════╝

```

<span style="background:gold; color:black; padding:4px 12px; border-radius:4px; font-weight:bold;">⭐ PRO</span>

# nessus-docker-analisis-seguridad-infra

Nessus scanner deployment with Docker.

## ⚠️ Important

The Nessus `.deb` file is **not included** due to licensing restrictions. You must download it separately from [Tenable](https://www.tenable.com/downloads/nessus).

## Quick Start

```bash
# Place the Nessus .deb file in this directory
docker build -t nessus-scanner .
docker run -d -p 8834:8834 nessus-scanner
```

Access the Nessus web interface at `https://localhost:8834`.

## Features

- Dockerized Nessus deployment
- Isolated scanning environment
- Easy setup and teardown

---

Powered by LASC Sentinel

---

## 🛡️ Capa de Seguridad y Mantenimiento Automatizado

Este repositorio cuenta con auditoría continua en GitHub Actions (`.github/workflows/security-scan.yml`) usando **únicamente herramientas 100% gratuitas / open-source**:

- **Detección de secretos:** `gitleaks` CLI `v8.30.1` (licencia MIT, sin cuotas ni llaves comerciales).
- **Auditoría de dependencias (CVE):** `google/osv-scanner-action` `v2.7.1` (Apache-2.0) contra la base pública OSV.
- **Análisis estático:** `Bandit`, `Ruff` (reglas de seguridad) y `ShellCheck`, además de `.github/dependabot.yml`.

> **📌 Regla obligatoria de mantenimiento:** Cada vez que se agregue una funcionalidad, módulo o mejora de seguridad, se **debe actualizar también este `README.md`** en el mismo cambio o Pull Request.

---

## 🤝 Cómo Contribuir (Humanos e IA)

¡Las mejoras de la comunidad y las propuestas asistidas por **IA** (Claude, Antigravity, Cursor, Copilot, ChatGPT) son bienvenidas mediante **Fork + Pull Request**!

- Lee la guía paso a paso en [`CONTRIBUTING.md`](./CONTRIBUTING.md).
- Nadie modifica la rama principal directamente: envía tu PR desde un Fork y el Owner lo revisará tras pasar los escáneres gratuitos de seguridad.

---

## 📜 Términos de Uso
El uso de este repositorio está sujeto a [`TERMS_OF_USE.md`](./TERMS_OF_USE.md).
