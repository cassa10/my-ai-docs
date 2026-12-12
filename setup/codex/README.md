# Codex y ChatGPT en otra PC

[Comparar setups](../README.md) · [Plugins](plugins.md) · [Skills](skills.md) · [MCP](mcps.md) · [Cuenta](chatgpt.md)

Referencia del 2026-12-12 en Windows con Codex CLI 0.177.1. La instalación de usuario conserva ocho plugins y ejecuta las tareas en una sola sesión. Los MCP de navegador e índice se eligen por proyecto. No requiere Claude.

## Checklist de instalación

### 1–2. Instalar e iniciar sesión

1. **Usuario.** Instalá [Codex](https://developers.openai.com/codex/quickstart/) y abrí una terminal nueva. Si preferís la CLI en Windows, macOS o Linux, con Node LTS y npm disponibles ejecutá `npm install -g @openai/codex` solo si aún falta el comando. Usá `codex login` y elegí tu cuenta de ChatGPT. Verificá con `codex login status`. Si ya hay una CLI, comprobá su origen antes de instalar otra.
2. **Equipo.** Instalá Git, Docker con contenedores Linux y [Engram](../../mcps/engram.md). CodeGraph y la imagen de Playwright solo hacen falta para [perfiles de proyecto](mcps.md). Verificá en PowerShell:

```powershell
codex --version
git --version
docker version
engram version
```

Docker debe mostrar cliente y servidor. Si falta el segundo, iniciá Docker Desktop o el motor de Docker. Si falta un comando, revisá el PATH. Cloná `https://github.com/cassa10/my-ai-docs.git` con Git si aún no lo hiciste y situate en la raíz.

### 3–6. Preparar el perfil de usuario

3. **Previsualizá** los cambios con `--dry-run` desde Git Bash en Windows o Bash en macOS y Linux. Si vas a editar archivos existentes, respaldalos en una carpeta privada.
4. **Instalá el perfil.** El script copia [AGENTS.template.md](AGENTS.template.md) como `AGENTS.md` y [config.template.toml](config.template.toml) como `config.toml` en `~/.codex/` o `CODEX_HOME`.

```bash
bash install.sh codex --dry-run
bash install.sh codex
```

5. **Combiná los cambios** si el script conserva archivos existentes. En TOML mantené una sola tabla `[agents]` con `enabled = false` y una entrada `[[skills.config]]` por selector de la plantilla. Si coincide con una regla anterior, ajustá su valor. Conservá los demás ajustes, permisos y proyectos. Si existe un `AGENTS.override.md` con contenido, revisalo porque tiene prioridad.
6. **Confirmá la ejecución directa.** Revisá el TOML, ejecutá `codex mcp list` para detectar errores de lectura y abrí una sesión nueva. Si se permite delegación, verificá la configuración específica del proyecto.

### 7–13. Completar la instalación

7. **Usuario.** Revisá `codex plugin marketplace list` y registrá los cuatro orígenes externos de [plugins](plugins.md). Si falta uno, verificá Git y el acceso a GitHub.
8. **Usuario.** Instalá los cuatro plugins del catálogo de Codex y los cuatro de los autores con [sus comandos](plugins.md). Si falta el catálogo remoto verificá la sesión y las políticas de tu espacio.
9. **Usuario.** Confirmá [las exclusiones](skills.md) en el selector de skills después de reiniciar. Las reglas del paso 5 ya las aplican.
10. **Usuario.** Registrá [Engram y Context7](mcps.md). Verificá las herramientas en `/mcp`. Si falla OAuth, repetí el login de Context7.
11. **Cuenta.** Revisá [ChatGPT y sus conexiones](chatgpt.md). Autorizá manualmente solo las cuentas necesarias.
12. **Proyecto.** Si corresponde, elegí [backend o fullstack](mcps.md). Revisá el TOML antes de marcar la carpeta como de confianza.
13. **Control final.** En Git Bash o Bash ejecutá `bash doctor.sh codex`. Desde el proyecto también podés correr el script con la ruta al clon de `my-ai-docs`. Comprobá `codex plugin list` y `codex mcp list`, primero fuera del proyecto y después en su raíz. Esperá ocho plugins de este perfil habilitados, ambos MCP de usuario y los servidores adicionales elegidos. En un chat nuevo verificá que Codex pueda resumir tus reglas y que el selector muestre los [skills activos](skills.md).

## Mantenimiento y recuperación

Anotá las versiones antes de [actualizar](plugins.md). Repetí los pasos 9 y 13 después. Si una actualización falla, cerrá Codex, compará los archivos con el respaldo y restaurá solo los afectados. Si no existían, apartá únicamente los recién creados. Revertí registros de plugins y autorizaciones por separado. No guardes el respaldo en Git.

Fuentes oficiales · [AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md) · [Configuración](https://developers.openai.com/codex/config-reference/) · [Subagentes](https://learn.chatgpt.com/docs/agent-configuration/subagents)
