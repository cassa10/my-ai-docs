# CodeGraph

## 📋 Información General

- **Nombre:** CodeGraph (paquete npm `@colbymchenry/codegraph`, comando `codegraph`)
- **Versión de referencia:** 1.6.2 (release del 2026-10-03)
- **Tipo:** Server (MCP por stdio) + CLI
- **Repositorio:** https://github.com/colbymchenry/codegraph (licencia MIT)
- **Estado en mi setup:** CLI 1.6.2 disponible. Se probó el MCP local en Wallet, Kaizen y Geobra. [Configuración por proyecto para Codex](../setup/codex/mcps.md).
- **Última revisión:** 2026-12-12

## 🎯 Propósito

CodeGraph mantiene un índice local de la estructura del código del proyecto. El agente lo consulta por MCP para obtener el código fuente por archivo, las rutas de llamada y el *blast radius* (el alcance de un cambio), sin tener que leer muchos archivos.

Según el README del proyecto:

- **Motor:** kernel en Rust con tree-sitter (20 lenguajes) y un motor portable para otros 14 lenguajes.
- **Índice:** un SQLite por proyecto en `.codegraph/codegraph.db`, con búsqueda full-text FTS5.
- **Alcance:** solo código fuente. No indexa documentación.
- **Sin LLM:** el indexado es local. No usa LLM ni API key.
- **Actualización:** un watcher nativo de archivos (debounce de 2 s) mantiene el índice al día. Al conectar el MCP, lo reconcilia con el estado de los archivos.

## 🧭 ¿Cuál usar? CodeGraph vs Graphify

CodeGraph y Graphify se complementan. Ninguno reemplaza al otro:

- **CodeGraph:** repos personales o de un solo mantenedor. Es el ideal para este repo (`my-ai-docs`).
- **Graphify** ([skills/graphify.md](../skills/graphify.md)): repos mantenidos por varias personas o por una comunidad. El grafo se regenera con CI, así nunca queda desactualizado.

| | CodeGraph | Graphify |
|---|---|---|
| Alcance | Solo código fuente | Código, docs, PDFs, imágenes, video y audio |
| Costo | Sin LLM ni API key (indexado local) | Usa LLM para docs, PDFs e imágenes. El código se parsea localmente |
| Frescura | Watcher en vivo (debounce de 2 s) | Se regenera con hooks de git o en CI |
| Ideal para | Repo personal o de un solo mantenedor | Repo con varios mantenedores, con CI que regenera el grafo |

> ⚠️ **No los actives juntos** en el mismo repo ni de forma global. Ambos escriben guía en `CLAUDE.md` y hooks que dirigen al agente.

## 🔧 Configuración

### Instalación

Requisitos: Windows está soportado (zips x64 y arm64, y npm). La CLI trae su propio runtime. La librería requiere Node.js 22.5 o superior; usar una versión LTS (ver [nodejs.org](https://nodejs.org)). En WSL2 hay limitaciones con rutas en `/mnt`. Verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).

Antes del primer uso, desactivar la telemetría con la variable `DO_NOT_TRACK=1` (ver [Variables de Entorno](#variables-de-entorno-requeridas)).

Para Codex usá [el TOML por proyecto](../setup/codex/mcps.md). Para Claude usá [el JSON por proyecto](../setup/claude/mcps.md). Ambas opciones evitan que un instalador cambie las reglas o agregue hooks.

Los pasos siguientes describen el instalador alternativo de Claude. No se ejecutaron en este repo. Si el instalador agrega instrucciones, trasladalas a `AGENTS.md` y conservá solo `@AGENTS.md` en `CLAUDE.md`.

```bash
# 1. CLI desde npm (paquete @colbymchenry/codegraph, versión de referencia 1.6.2)
npm i -g @colbymchenry/codegraph

# 2. Dentro de la carpeta del proyecto: instalación local (recomendada, no global)
codegraph install --location local
#    Cuando pregunte por el hook de prompt (codegraph prompt-hook), responder NO

# 3. Inicializar el índice del proyecto
codegraph init

# 4. Desactivar la telemetría (activada por defecto)
codegraph telemetry off
```

Desinstalar: `codegraph uninstall`. Antes, revisar qué quita: verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).

> ⚠️ **No uses el one-liner `install.ps1` del README.** Ejecuta código sin revisar, no verifica SHA256 y modifica el PATH del usuario. Usar los pasos de arriba.

### Qué escribe `codegraph install` sin `--location local`

La instalación por defecto (global) escribe en:

- `~/.claude.json`: la entrada MCP, con `alwaysLoad`.
- `~/.claude/settings.json`: permite automáticamente `mcp__codegraph__*` y agrega un hook `UserPromptSubmit` con `codegraph prompt-hook` (la respuesta por defecto es sí).
- `~/.claude/CLAUDE.md`: una sección con instrucciones para el agente.

Por eso se recomienda `--location local`. Qué escribe exactamente esa opción: verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).

### Configuración JSON

El servidor MCP se lanza con `codegraph serve --mcp`:

```json
{
  "mcpServers": {
    "codegraph": {
      "command": "codegraph",
      "args": ["serve", "--mcp"]
    }
  }
}
```

Con `codegraph install --location local` el instalador escribe esta entrada. En qué archivo queda: verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).

## 🔌 Recursos Disponibles

### Resources

No documentados en esta guía. Verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).

### Tools

1. **`codegraph_explore`** (herramienta por defecto)
   - **Descripción:** código fuente por archivo, rutas de llamada y *blast radius*.
   - **Parámetros:** no documentados en esta guía. Verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).
   - **Retorna:** código fuente, rutas de llamada y alcance del impacto. Formato exacto: verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).

Herramientas opcionales (opt-in): `node`, `search`, `callers`, `callees`, `impact`, `files`, `status`. Cómo activarlas: verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).

Extras de la CLI: `codegraph affected`, `codegraph cycles`, `codegraph implementations`. Argumentos y salida: verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).

### Prompts

No documentados en esta guía. Verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).

## 📚 Ejemplos de Uso

### Ejemplo 1: Usar la herramienta por defecto

```
Usa codegraph_explore para ver la fuente de `<función>` y quién la llama antes de cambiarla.
```

**Resultado esperado:** el agente consulta `codegraph_explore` y responde con el código fuente por archivo y las rutas de llamada. Formato exacto: verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).

### Ejemplo 2: Usar la CLI

```bash
# Extras de la CLI. Argumentos y salida: verificar en la documentación oficial
codegraph affected
codegraph cycles
codegraph implementations
```

## 🔐 Autenticación y Seguridad

### Variables de Entorno Requeridas

No requiere ninguna: no usa API key. Recomendada: `DO_NOT_TRACK=1`, que desactiva la telemetría.

```bash
# Git Bash
export DO_NOT_TRACK=1
```

```powershell
# PowerShell
$env:DO_NOT_TRACK = "1"
```

Alternativa: `codegraph telemetry off`.

### Permisos Necesarios

- [ ] Lectura del código del proyecto (el indexado es local).
- [ ] Escritura de `.codegraph/codegraph.db` dentro del proyecto.
- [ ] Solo con la instalación global: escritura en `~/.claude.json`, `~/.claude/settings.json` y `~/.claude/CLAUDE.md`.
- [ ] Red: chequeo diario de actualizaciones contra GitHub, y envío de telemetría (desactivable).

### Privacidad y seguridad

- **Telemetría activada por defecto:** envía datos anonimizados a `telemetry.getcodegraph.com`. El README dice *no data leaves your machine*, pero la telemetría sí sale de la máquina. Apagarla con `codegraph telemetry off` o con `DO_NOT_TRACK=1`. Detalle en `TELEMETRY.md` del repositorio.
- **Actualizaciones:** chequeo diario contra GitHub.
- **Paquete npm:** no declara scripts de instalación y se publica con provenance (SLSA v1).
- **Instalador:** no usar el `install.ps1` del README (ver Instalación).
- **`.codegraph/`:** no subirla al repositorio. Verificar en la documentación oficial si `codegraph init` la agrega al `.gitignore` ([repo](https://github.com/colbymchenry/codegraph)). Si no lo hace, agregarla a mano.

## 🤖 Agentes Compatibles

- **Claude Code:** instalación con `codegraph install` (ver Configuración).
- **Codex:** configuración MCP por proyecto mediante [los ejemplos TOML](../setup/codex/mcps.md).

## 🔗 Dependencias

### Paquetes Requeridos

- `@colbymchenry/codegraph` (npm) - versión de referencia 1.6.2, licencia MIT.
- Node.js 22.5 o superior para la librería (la CLI trae su runtime). Usar una versión LTS.

### MCPs Relacionados

- [Engram](./engram.md) - memoria entre sesiones. Complementario: Engram guarda decisiones y resúmenes de sesión; CodeGraph indexa la estructura del código.
- [Graphify](../skills/graphify.md) - skill (con un servidor MCP opcional). Otro alcance y otra forma de mantener el grafo al día. Ver la sección "¿Cuál usar?".

## ⚠️ Limitaciones

- Solo código fuente: no indexa docs, PDFs ni imágenes. Para eso está Graphify.
- Los benchmarks son autoreportados por el proyecto (7 repos, 2026-08-05): 88% menos llamadas a herramientas, 62% menos tokens y un 44% menos de costo (rango de 13% a 78%). El README admite unos ~80% más de contexto residente. No los verificamos acá.
- La telemetría viene activada por defecto (ver Privacidad y seguridad).
- Issue conocido #1816: `codegraph ui` responde como comando desconocido.
- WSL2: hay limitaciones con rutas en `/mnt`. Verificar en la documentación oficial ([repo](https://github.com/colbymchenry/codegraph)).
- La instalación global escribe en archivos globales de Claude Code. Usar `--location local`.

## 🐛 Troubleshooting

### Problema 1: `codegraph ui` responde con comando desconocido

**Solución:**
```
Es el issue conocido #1816 del proyecto. Esta guía no documenta una solución.
Revisar su estado en https://github.com/colbymchenry/codegraph/issues
```

### Problema 2: Quedaron entradas globales de una instalación anterior

**Solución:**
```
codegraph uninstall
```
Antes, revisar qué quita (verificar en la documentación oficial: https://github.com/colbymchenry/codegraph). Después, revisar `~/.claude.json`, `~/.claude/settings.json` y `~/.claude/CLAUDE.md`.

### Problema 3: Los resultados parecen desactualizados

**Solución:**
```
Reconectar el servidor MCP. Al conectar, CodeGraph reconcilia el índice con los archivos.
Si el problema sigue, verificar en la documentación oficial: https://github.com/colbymchenry/codegraph
```

## 📖 Referencias

- [Repositorio y README](https://github.com/colbymchenry/codegraph)
- [Paquete en npm](https://www.npmjs.com/package/@colbymchenry/codegraph)
- [Issues](https://github.com/colbymchenry/codegraph/issues)
- `TELEMETRY.md` y `src/installer` del [repositorio](https://github.com/colbymchenry/codegraph)
- [Especificación MCP](https://modelcontextprotocol.io)

## 📌 Notas Adicionales

- Esta guía se basó en el README del repositorio (release v1.6.2), en `TELEMETRY.md` y en `src/installer`. Revisada el 2026-11-09. Si cambian los comandos o la telemetría, revisar la fuente antes de actualizar.
- El 2026-12-12 se verificaron la inicialización y las consultas por stdio en los perfiles de [Wallet](https://github.com/cassa10/oh-my-wallet/pull/8), [Kaizen](https://github.com/cassa10/kaizen-gaucho/pull/125) y [Geobra](https://github.com/cassa10/geobra-landing/pull/55).

---

**Tags:** #mcp #cli #code-graph #claude-code #tree-sitter
