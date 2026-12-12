# Skills activos y exclusiones

[Volver al setup](README.md) · [Documentación oficial](https://developers.openai.com/codex/skills/) · 2026-12-12

La [plantilla TOML](config.template.toml) aplica 21 reglas por nombre exacto. Conserva los ocho plugins. La verificación con Codex CLI 0.177.1 dio 134 entradas originales, 20 excluidas dentro de los plugins y **114 activas**. La regla adicional de Orca afecta solo a equipos que ya tienen `orchestration`.

| Origen | Activos | Exclusiones |
|---|---:|---|
| Engineering Suite | 69 | Las seis variantes de Ponytail compartidas con el plugin del autor y `test-driven-development` de Superpowers. También `code-review`, `doubt-driven-development`, `implement-spec`, `improve-codebase-architecture`, `grilling`, `wayfinder` por delegación. |
| Superpowers | 10 | `dispatching-parallel-agents`, `subagent-driven-development`, `requesting-code-review`, `diagnosing-superpowers`, `writing-skills` |
| Caveman | 19 | `cavecrew` |
| Ponytail | 6 | `ponytail-task-to-pr`, que también puede lanzar otra CLI |
| Build Web Apps | 6 | Ninguna |
| Modern Web Guidance | 2 | Ninguna |
| Engram | 1 | Ninguna |
| i-have-adhd | 1 | Ninguna |

Para revisar cambios elegí `$engineering-suite:code-review-and-quality`. Para TDD, `$superpowers:test-driven-development`. El skill `$superpowers:executing-plans` admite ejecución directa. Las preferencias de usuario piden autorrevisión cuando un flujo ofrece delegar.

Tras actualizar, abrí un chat nuevo y comprobá el selector `$`. Buscá por nombre y origen. Por ejemplo, debe aparecer `ponytail:ponytail-review` y quedar fuera `engineering-suite:ponytail-review`. Si cambió un nombre, ajustá solo su selector. Evitá rutas de caché con versiones. Si hay reglas repetidas sobre el mismo skill, gana la última coincidencia.
