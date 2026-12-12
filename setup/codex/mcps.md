# MCP para Codex por alcance

[Volver a la checklist](README.md) · [Guía oficial](https://developers.openai.com/codex/mcp/) · 2026-12-12

## Usuario · registrar una sola vez

El plugin de Engram aporta instrucciones y hooks. Para las herramientas de memoria, instalá el [binario de Engram](../../mcps/engram.md) en el PATH. Se verificó con v3.7.0. Si ya usaste `engram setup codex`, revisá `codex mcp list` para evitar duplicados.

```powershell
engram version
codex mcp add engram -- engram mcp --tools=agent
codex mcp add context7 --url https://mcp.context7.com/mcp
```

Completá OAuth para [Context7](https://github.com/upstash/context7/blob/master/docs/clients/codex.mdx) cuando lo solicite. Para volver a autenticarte usá `codex mcp login context7`. Limitá las consultas remotas a documentación pública. Mantené credenciales y datos privados fuera del repo.

`codex mcp list` debe mostrar ambos habilitados. En la máquina de referencia, `/mcp` y el inventario del servidor permiten comprobar 23 herramientas locales de Engram y dos de Context7. `Unsupported` en la columna de autenticación de Engram indica que el proceso local no usa OAuth.

## Proyecto · elegir un perfil

| Perfil | CodeGraph | Playwright MCP | Caso |
|---|---|---|---|
| [Backend](examples/backend/config.toml) | Activo | Inactivo | [Wallet](https://github.com/cassa10/oh-my-wallet/pull/8), todavía sin web |
| [Fullstack](examples/fullstack/config.toml) | Activo | Activo | [Kaizen](https://github.com/cassa10/kaizen-gaucho/pull/125) y [Geobra](https://github.com/cassa10/geobra-landing/pull/55), con web en Docker |

Ambos heredan los MCP del usuario. [Graphify](../../skills/graphify.md) es una alternativa para proyectos que requieren indexar documentación. Elegí un solo indexador por repo. No ejecutes `graphify install --platform codex` sin revisar el alcance de instalación en [su guía](https://docs.graphify.com).

1. Revisá [CodeGraph](https://github.com/colbymchenry/codegraph). Si falta, instalá su CLI de usuario con `npm install -g @colbymchenry/codegraph@1.6.2` tras comprobar la versión. El binario se comparte. Cada servidor y cada índice quedan en su repo. No uses `codegraph install` con estos perfiles.
2. Desde el clon de **my-ai-docs**, indicá la carpeta destino y elegí un perfil. Si ya existe TOML, combiná manualmente las tablas que falten.

```powershell
$repo = Resolve-Path (Read-Host 'Carpeta raíz del proyecto')
$perfil = 'backend'  # o 'fullstack'
New-Item -ItemType Directory -Force "$repo/.codex" | Out-Null
if (!(Test-Path "$repo/.codex/config.toml")) {
    Copy-Item "setup/codex/examples/$perfil/config.toml" "$repo/.codex/config.toml"
}
Set-Location $repo
$env:DO_NOT_TRACK = '1'
codegraph --version
codegraph init
codegraph status
```

3. Agregá `/.codegraph/` al `.gitignore`. En macOS/Linux, desde el clon usá `mkdir -p "$repo/.codex"` y `cp -n setup/codex/examples/backend/config.toml "$repo/.codex/config.toml"` tras definir `repo`. Entrá en la raíz y ejecutá `export DO_NOT_TRACK=1`, `codegraph init` y `codegraph status`. Si ya hay índice, usá `codegraph sync`.
4. Para fullstack levantá la web primero. Ejecutá `docker ps --format "{{.Names}}"` y reemplazá `miapp-web-1` en el TOML por el contenedor web real. La URL que abre Chromium usa **el puerto interno**, aunque el puerto publicado sea distinto.
5. Abrí Codex en la raíz tras revisar y confiar en el proyecto. Ejecutá `codex mcp list` y verificá `/mcp`. Pedí una consulta de símbolo con `codegraph_explore`. En fullstack, pedí a Playwright abrir la web de prueba y confirmar el título sin enviar formularios. Si no conecta, comprobá el nombre de contenedor y reiniciá Codex tras recrear la web.

| Proyecto | Comando desde el repo | Opción de red en el TOML | URL para Playwright |
|---|---|---|---|
| [Kaizen](https://github.com/cassa10/kaizen-gaucho/pull/125) | `docker compose -f deploy/compose.dev.yaml up -d` | `container:kaizen-gaucho-dev-web-1` | `http://localhost:5173/login` |
| [Geobra](https://github.com/cassa10/geobra-landing/pull/55) | `docker compose -p geobra-landing up -d --build` | `container:geobra-landing-web-1` | `http://localhost:8080/` y `http://localhost:8080/api/health` |

Si Geobra comparte el equipo con otro servicio en el puerto 8080 del host, configurá `WEB_PORT=18082` al levantar Compose. Conservá el puerto 8080 en la URL interna.

## Aislamiento y actualización

[Playwright MCP de Microsoft](https://github.com/microsoft/playwright-mcp) corre por stdio con Chromium efímero, sin montar la carpeta personal. El contenedor comparte la red de la web y puede acceder a sus servicios. Usá entornos de prueba. No conectes sesiones personales. Si la web no está disponible, dejá `enabled = false` en la tabla de Playwright hasta necesitarla.

Docker descarga la imagen fijada en la primera ejecución. Para actualizar, consultá `docker buildx imagetools inspect mcr.microsoft.com/playwright/mcp:latest`, revisá la publicación y reemplazá el digest en ambos ejemplos y los proyectos elegidos. Repetí las pruebas. El paquete de tests E2E de la aplicación se actualiza por separado.
