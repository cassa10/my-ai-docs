# Claude Code · MCP

[Volver al setup](README.md) · [Documentación oficial](https://code.claude.com/docs/en/mcp) · 2026-12-12

## Usuario

Instalá el [binario de Engram](../../mcps/engram.md) en el PATH. Revisá `claude mcp list` y `/mcp` antes de agregar nada. Si el plugin ya ofrece el servidor, omití su registro duplicado.

```powershell
engram version
claude mcp add --scope user --transport stdio engram -- engram mcp --tools=agent
claude mcp add --scope user --transport http context7 https://mcp.context7.com/mcp
claude mcp list
```

Autorizá Context7 desde `/mcp` si lo pide. Consultá solo documentación pública. Para retirar un registro manual usá, por ejemplo, `claude mcp remove --scope user context7`. Excalidraw es opcional y queda fuera de esta instalación base.

## Proyecto

Para [CodeGraph](../../mcps/codegraph.md), instalá su CLI, ejecutá `codegraph init` en la raíz y agregá `/.codegraph/` a Gitignore. Combiná este bloque con el archivo `.mcp.json` del repo y revisalo antes de aceptar el servidor en Claude.

```json
{
  "mcpServers": {
    "codegraph": {
      "command": "codegraph",
      "args": ["serve", "--mcp", "--path", "."],
      "env": { "DO_NOT_TRACK": "1" }
    }
  }
}
```

Para una web local podés añadir [Playwright](../../mcps/playwright.md) bajo `mcpServers`. Usá un navegador aislado y datos de prueba. Conservá las instrucciones del repo en `AGENTS.md` y el import en `CLAUDE.md`. Nunca guardes claves en el JSON.
