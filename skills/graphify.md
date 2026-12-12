# Graphify

## 📋 Información General

- **Nombre:** Graphify (paquete PyPI `graphifyy`, comando `graphify`, skill `/graphify`)
- **Versión de referencia:** 0.9.104 (release del 2026-11-08)
- **Repositorio:** https://github.com/Graphify-Labs/graphify (licencia Apache-2.0)
- **Tipo:** skill para agentes + CLI. Incluye además un servidor MCP opcional (`graphify-mcp`).
- **Agentes compatibles:** Claude Code, Cursor, Codex, Gemini CLI, GitHub Copilot y otros (lista completa en su documentación)
- **Última revisión:** 2026-11-09

## 🏠 Estado en mi setup

- **Instalado globalmente:** no. El CLI global (`graphifyy` 0.9.103, instalado con uv) se desinstaló el 2026-11-09.
- **Dónde se usa:** solo por repo, y solo en repos con varios mantenedores (ahí el grafo se regenera con CI).
- **Skill global:** no. No usar `graphify install` en este setup (ver Instalación).

## 🎯 Propósito

Convierte un proyecto (código, docs, PDFs, imágenes, video y audio) en un grafo de conocimiento que se consulta en vez de hacer `grep` en todos los archivos. Genera tres archivos en `graphify-out/`:

- `graph.html`: visualización interactiva en el navegador.
- `GRAPH_REPORT.md`: conceptos clave, conexiones inesperadas y preguntas sugeridas.
- `graph.json`: el grafo completo, para consultarlo sin volver a leer los archivos.

Cada arista se etiqueta como `EXTRACTED` (explícita en el origen) o `INFERRED` (deducida por graphify), así se distingue lo leído de lo inferido.

## 🧭 ¿Cuál usar? CodeGraph vs Graphify

CodeGraph y Graphify se complementan. Ninguno reemplaza al otro:

- **CodeGraph** ([mcps/codegraph.md](../mcps/codegraph.md)): repos personales o de un solo mantenedor. Es el ideal para este repo (`my-ai-docs`).
- **Graphify:** repos mantenidos por varias personas o por una comunidad. El grafo se regenera con CI, así nunca queda desactualizado.

| | CodeGraph | Graphify |
|---|---|---|
| Alcance | Solo código fuente | Código, docs, PDFs, imágenes, video y audio |
| Costo | Sin LLM ni API key (indexado local) | Usa LLM para docs, PDFs e imágenes. El código se parsea localmente |
| Frescura | Watcher en vivo (debounce de 2 s) | Se regenera con hooks de git o en CI |
| Ideal para | Repo personal o de un solo mantenedor | Repo con varios mantenedores, con CI que regenera el grafo |

> ⚠️ **No los actives juntos** en el mismo repo ni de forma global. Ambos escriben guía en `CLAUDE.md` y hooks que dirigen al agente.

## 🔧 Instalación

Requisitos: Python 3.12 o superior (recomendado) y [uv](https://docs.astral.sh/uv/) (o pipx).

- **Python:** PyPI declara `>=3.10`, pero Python 3.10 llegó a su fin de soporte (EOL) el 2026-10-01. No usarlo. Verificar las fechas en la documentación oficial ([endoflife.date](https://endoflife.date/python)).

> ⚠️ **Seguridad: versión mínima 0.9.104.** Esa versión corrige una inyección de comandos en el runbook de `/graphify`, que ocurría con nombres de carpeta que contienen comillas o sustitución de shell. Usar 0.9.104 o superior.

> ⚠️ **No usar en este setup: instalación global.** `uv tool install graphifyy` instala el CLI de forma global, y `graphify install` instala el skill de forma global (ver abajo). Graphify se configura solo por repo.

> El paquete oficial es `graphifyy` (con doble `y`). El proyecto avisa que otros paquetes `graphify*` en PyPI no están afiliados. Verificar el nombre antes de instalar.

### Qué escribe `graphify install` en Claude Code (global, no usar en este setup)

- Copia el skill a `~/.claude/skills/graphify/SKILL.md` (o a `CLAUDE_CONFIG_DIR`, si está definida).
- Agrega un bloque de registro a tu `~/.claude/CLAUDE.md` global. Si ya tenés reglas propias ahí, hacé una copia de respaldo antes de instalar.
- `graphify uninstall` intenta revertir estos cambios. Si quitás el skill a mano, revisá también el bloque de `CLAUDE.md`.

### Instalación por repo

- **Hooks de Claude Code por proyecto:** `graphify claude install --project` agrega hooks `PreToolUse` y `SessionStart` en `.claude/settings.json`, solo para el proyecto. Quitarlos con `graphify claude uninstall`. Sin `--project` no quedan limitados al proyecto. Verificar en la documentación oficial a qué archivo escribe ([docs](https://docs.graphify.com)).
- **Hooks de git por repo:** `graphify hook install` reconstruye el grafo al hacer commit y al cambiar de rama. También agrega un merge driver de git. Qué hace exactamente: verificar en la documentación oficial ([docs](https://docs.graphify.com)).
- **Reconstrucción incremental:** el flag `--update` reconstruye el grafo de forma incremental. Qué comando lo acepta y su sintaxis exacta: verificar en la documentación oficial ([docs](https://docs.graphify.com)).
- **Skill por proyecto:** no verificado si el skill puede instalarse solo para un proyecto. Verificar en la documentación oficial ([docs](https://docs.graphify.com)) antes de copiarlo a mano.

Para construir el grafo, dentro del repo, en el asistente de IA:

```
/graphify .
```

### Regenerar el grafo en CI (repos con varios mantenedores)

Política: en repos con varios mantenedores, el grafo se regenera en el pipeline de CI, para que nunca quede desactualizado. El disparador exacto lo define cada repo.

- El workflow no está documentado en esta guía, y no se incluye un archivo de pipeline. Cómo configurar el job, sus disparadores y dónde se guarda el resultado: verificar en la documentación oficial ([docs](https://docs.graphify.com)).
- Si el CI usa un proveedor de modelo (para docs, PDFs o imágenes), la clave de API va como secreto o variable de entorno del CI. Nunca en el repo.
- Antes de publicar `graphify-out/` desde CI, revisar la sección de privacidad: contiene rutas, nombres de funciones y fragmentos de comentarios.

## 🔌 Uso

| Comando | Para qué sirve |
|---|---|
| `/graphify .` | Construye el grafo desde el asistente de IA |
| `graphify query "<pregunta>"` | Devuelve el subgrafo relevante para una pregunta en lenguaje natural |
| `graphify path A B` | Muestra el camino más corto entre dos conceptos |
| `graphify explain "<concepto>"` | Describe un nodo y sus conexiones |
| `graphify update .` | Actualiza el grafo después de cambios |
| `graphify extract . --backend claude` | Extracción sin asistente, con un proveedor de modelo configurado |
| `graphify uninstall` | Quita el skill y los registros de todas las plataformas. Con `--purge`, también borra `graphify-out/` |

Ejemplo de salida de `graphify explain` (sobre el código de FastAPI, según el README del proyecto):

```text
Node: APIRouter
  Source:    routing.py L2210
  Community: 2
  Degree:    47
```

## 🧩 Servidor MCP (opcional)

El paquete incluye el comando `graphify-mcp`, que sirve el grafo a otros agentes por MCP:

- **stdio** (por defecto): cada cliente lo lanza como proceso local.
- **HTTP** (`--transport http`): escucha en `127.0.0.1:8080` por defecto. Cambiar `--host` y `--port` según tu caso.
- Si exponés el transporte HTTP, activar autenticación con `--api-key` o la variable `GRAPHIFY_API_KEY`. Sin clave, cualquiera en la red que alcance el puerto puede consultar el grafo.

## 🔐 Privacidad y datos

Según el README del proyecto:

- **Código:** se parsea localmente con tree-sitter. No sale de la máquina y no requiere API key.
- **Video y audio:** se transcriben localmente con faster-whisper.
- **Docs, PDFs e imágenes:** se envían al modelo de tu asistente para la extracción semántica. Con `graphify extract` headless, se envían al proveedor cuya clave de API esté configurada.
- **Telemetría:** el proyecto declara que no tiene telemetría ni analítica.
- **Log de consultas:** está apagado por defecto. Se activa con `GRAPHIFY_QUERY_LOG_ENABLE=1`, y en ese caso guarda las preguntas en `~/.cache/graphify-queries.log`.

> ⚠️ **`graphify-out/` contiene información del código:** rutas de archivos, nombres de funciones y fragmentos de comentarios. Agregarlo a `.gitignore` y no subirlo a repositorios públicos.

Las claves de API de los proveedores se pasan por variables de entorno. No las escribas en archivos del repo.

## ⚠️ Limitaciones

- El proyecto ofrece también Graphify Cloud, un servicio pago con prueba gratuita. No está cubierto por esta guía.
- Los benchmarks publicados por el proyecto son suyos. No los verificamos acá.
- La calidad de la extracción de docs e imágenes depende del modelo que uses.
- Algunas funciones de `install` modifican archivos globales de configuración. Hacer respaldo antes de instalar.

## 📖 Referencias

- [Repositorio](https://github.com/Graphify-Labs/graphify)
- [Documentación](https://docs.graphify.com)
- [Paquete en PyPI](https://pypi.org/project/graphifyy/)
- [Seguridad](https://github.com/Graphify-Labs/graphify/blob/v8/SECURITY.md)

---

**Tags:** #skill #cli #knowledge-graph #claude-code #mcp
