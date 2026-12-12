# Configurar otra PC

Elegí una guía y seguí sus pasos desde la raíz de este clon. No hay dependencias entre los dos setups.

En Windows abrí **Git Bash** desde [Git for Windows](https://gitforwindows.org/). En macOS y Linux usá Bash. Los mismos scripts sirven para los dos perfiles.

```bash
bash install.sh codex --dry-run   # vista previa, sin escrituras
bash install.sh codex             # o usá claude como perfil
bash doctor.sh codex              # o usá claude como perfil
```

[`install.sh`](../install.sh) crea los archivos de usuario que falten y conserva los existentes. Devuelve 1 cuando detecta archivos distintos que requieren revisión. [`doctor.sh`](../doctor.sh) devuelve 1 cuando encuentra un requisito pendiente. Ambos aceptan `--help`. Abrí la guía del perfil para completar plugins, autenticación y MCP.

| | [Claude Code](claude/README.md) | [Codex/ChatGPT](codex/README.md) |
|---|---|---|
| Usuario | `~/.claude/` | `~/.codex/` o `CODEX_HOME` |
| Reglas | [AGENTS.md](claude/AGENTS.md) importado por CLAUDE.md | [Plantilla](codex/AGENTS.template.md) instalada como AGENTS.md |
| Ajustes | [settings.json](claude/settings.template.json) | [config.toml](codex/config.template.toml) |
| Ejecución | [Cuatro agentes](../agents/README.md) | Directa, sin subagentes |
| Plugins | [Catálogos de Claude](claude/plugins.md) | [Catálogos de Codex](codex/plugins.md) y [exclusiones](codex/skills.md) |
| MCP de usuario | [Engram y Context7](claude/mcps.md) | [Engram y Context7](codex/mcps.md) |
| MCP de proyecto | `.mcp.json` | `.codex/config.toml` |
| Pruebas temporales | Docker | Docker |
| Versiones | LTS o con soporte | LTS o con soporte |

En Windows, `~` corresponde a `$HOME` en PowerShell. En cada repo las reglas compartidas viven en [AGENTS.md](../AGENTS.md) y [CLAUDE.md](../CLAUDE.md) solo contiene `@AGENTS.md`. Las preferencias personales se instalan fuera del clon.

**Al migrar** guardá respaldos privados. Reinstalá plugins, iniciá sesión y autorizá conexiones nuevamente. No subas credenciales, historial, cachés, perfiles del navegador, bases de memoria, índices ni el directorio de usuario completo.
