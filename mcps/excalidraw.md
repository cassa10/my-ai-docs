# Excalidraw

## 📋 Información General

- **Nombre:** Excalidraw (servidor MCP de yctimlin)
- **Tipo:** Local (stdio), lanzado con `npx`
- **Paquete:** `mcp-excalidraw-server` (npm). Ojo: `excalidraw-mcp` es otro paquete.
- **Origen:** No afiliado al equipo de Excalidraw, según su README (consultado 2026-12-07).
- **Acceso:** transporte stdio local
- **Licencia:** MIT
- **Última revisión:** 2026-12-07

## 🎯 Propósito

Permite al agente crear y editar elementos en un canvas de Excalidraw (el README lista `update_element` entre las tools) (README, consultado 2026-12-07), describir y exportar la escena, y mover el viewport. Sirve para armar diagramas y wireframes que después podés editar en Excalidraw.

## 🔧 Configuración

Instalación con el comando del README:

```bash
claude mcp add excalidraw --scope user -- npx -y mcp-excalidraw-server
```

La [documentación de Claude Code](https://code.claude.com/docs/en/mcp) muestra `claude mcp add --transport stdio myserver -- npx <MCP_SERVER_PACKAGE>` como ejemplo; el `--` separa las opciones de Claude Code del comando del servidor. `--scope user` agrega el servidor a la configuración de usuario, disponible en todos tus proyectos (consultado 2026-12-07, code.claude.com/docs/en/mcp).

El README también documenta una variante con `node` local y una variante Docker (`ghcr.io/yctimlin/mcp_excalidraw:latest`). El tag `:latest` no fija versión. Según el README, ambas levantan un servidor de canvas en el puerto 3000. Si la variante `npx` hace lo mismo: no verificado.

## 🔌 Recursos Disponibles

El README indica 27 tools. Ejemplos: `create_element`, `describe_scene`, `export_scene`, `snapshot_scene`, `set_viewport`. Esta guía todavía no lista las 27: revisá el README.

## 🔐 Autenticación y Seguridad

- Credenciales: no verificado. Revisá el README antes de instalar.
- Mantenedor único en npm: yctimlin. No se hizo revisión de procedencia (provenance) del paquete.
- Revisá el repositorio antes de instalar, sobre todo el código que corre con `npx`.
- Puerto 3000 (por defecto en 127.0.0.1, según el README) en las variantes del README. Si la variante `npx` expone ese puerto en la red: no verificado.
- Nombre: el paquete correcto es `mcp-excalidraw-server`. Según `npm view` (npm, consultado 2026-12-07; solo lectura), `mcp-excalidraw-server` tiene como mantenedor a yctimlin y su `repository` apunta a https://github.com/yctimlin/mcp_excalidraw. `excalidraw-mcp` tiene como mantenedor a yctimlin y no tiene campo `repository`.

## ⚠️ Limitaciones

- **Node.js:** requiere Node.js >= 20.0.0 (campo `engines` de npm y README). Node 20 llegó a fin de vida el 2026-04-30 (endoflife.date). Usá una versión LTS vigente y confirmala en nodejs.org (no verificado cuál es hoy).
- **Versión:** la última publicada en npm es 2.2.0 (2026-11-10). `npx -y` sin versión: no verificado si se ejecuta la última publicada o una copia en caché. Fijar `mcp-excalidraw-server@2.2.0` es una sugerencia no probada.
- La rama `main` tiene commits posteriores a 2.2.0 (último commit 2026-11-28).

## 🐛 Troubleshooting

### Problema 1: Falla al conectar en Windows (no verificado)

**Solución:**
- No verificado si `npx` nativo de Windows funciona sin cambios.
- Una guía comunitaria (no oficial) indica que hace falta envolver `npx` con "cmd /c"; no probada en Windows. El README (consultado 2026-12-07) no menciona `cmd /c`.
- Probá la configuración en tu equipo antes de darla por buena.
- Revisá el estado con `claude mcp list` (documentación de Claude Code, consultada 2026-12-07).

## 📖 Referencias

- [Repositorio](https://github.com/yctimlin/mcp_excalidraw)
- [README](https://raw.githubusercontent.com/yctimlin/mcp_excalidraw/main/README.md)
- [Paquete en npm](https://www.npmjs.com/package/mcp-excalidraw-server)
- [Claude Code: MCP](https://code.claude.com/docs/en/mcp)
- [Guía comunitaria para Windows (no oficial)](https://dev.to/ratamaha/claude-code-mcp-server-setup-on-windows-4clo)
- [endoflife.date (JSON de la API)](https://endoflife.date/api/nodejs.json)

---

**Tags:** #mcp #excalidraw #diagramas #wireframes #local
