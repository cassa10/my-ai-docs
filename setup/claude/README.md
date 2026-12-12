# Claude Code en otra PC

Guía independiente · 2026-12-12 · [Elegir otro setup](../README.md)

## 1. Preparar el equipo

Instalá Git, Docker y [Claude Code](https://code.claude.com/docs/en/quickstart). En Windows usá PowerShell y Git para Windows. En macOS o Linux seguí el instalador oficial para tu sistema.

```powershell
winget install Anthropic.ClaudeCode
git --version
docker version
claude --version
claude
```

Iniciá sesión y salí del asistente. Si no aparece la CLI, reabrí la terminal y verificá el PATH. Ejecutá el resto desde la raíz de este clon.

## 2. Instalar las instrucciones y los agentes

[AGENTS.md](AGENTS.md) contiene las reglas específicas de este perfil. [CLAUDE.md](CLAUDE.md) solo importa `@AGENTS.md`. Mantené ambos en la misma carpeta como indica la [guía de memoria](https://code.claude.com/docs/en/memory).

Abrí Git Bash en Windows o Bash en macOS y Linux.

```bash
bash install.sh claude --dry-run
bash install.sh claude
```

El script escribe los archivos faltantes en `~/.claude/` o `CLAUDE_CONFIG_DIR`. Si informa diferencias, respaldá los archivos que vayas a modificar. Combiná las reglas existentes en `AGENTS.md` antes de dejar `CLAUDE.md` con la única línea `@AGENTS.md`. Comprobá que tu cuenta tenga los modelos y las herramientas de los [cuatro perfiles](../../agents/README.md).

## 3. Revisar permisos y configuración

Revisá [settings.template.json](settings.template.json) antes de instalar. Incluye permisos de memoria, modelos y opciones de plugins. Si ya tenés `settings.json`, incorporá solo las preferencias aprobadas. Para activar la barra opcional en Windows, copiá el bloque `statusLine` de la plantilla y reemplazá `<RUTA_HOME>` por tu carpeta personal. Si usás `CLAUDE_CONFIG_DIR`, adaptá la ruta a donde quedó [statusline.ps1](statusline.ps1). Entrecomillá las rutas con espacios.

## 4. Completar y verificar

Seguí [plugins y marketplaces](plugins.md) y [MCP por alcance](mcps.md). Ejecutá `bash doctor.sh claude`. Reiniciá Claude y verificá `claude plugin list`, `/memory` (import y reglas), `/agents` (cuatro perfiles) y `/mcp`. Los conectores de cuenta requieren autorización propia. Si faltan, revisá la cuenta y el origen del plugin.

Para volver atrás, cerrá Claude y recuperá solo los archivos afectados desde el respaldo. Retirá por CLI los plugins y MCP que hayas agregado. No copies credenciales, historial, cachés ni carpetas sincronizadas de otra máquina.
