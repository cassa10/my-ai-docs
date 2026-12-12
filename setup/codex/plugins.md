# Plugins de usuario de Codex

Referencia del 2026-12-12. La versión instalada se consulta con `codex plugin list`. En otra PC se obtiene la disponible al instalar. Revisá el origen y los permisos antes de aceptar una actualización.

## Elegir un plugin

| Plugin de Codex | Versión | Skills | Cuándo usarlo |
|---|---|---:|---|
| [Superpowers](https://github.com/obra/superpowers) | 7.1.0 | 15 | Planificación, TDD, depuración y verificación |
| Engineering Suite | 1.1.1 | 82 | Alternativa a Engineering para arquitectura, revisión, documentación, CI y pruebas |
| [Build Web Apps](https://github.com/openai/plugins/tree/main/plugins/build-web-apps) | 0.1.2 | 6 | Alternativa a Frontend Design con construcción y pruebas en navegador |
| [Caveman](https://github.com/JuliusBrussee/caveman) | 2.7.0 | 20 | Respuestas breves, exploración y cambios acotados |
| [Ponytail](https://github.com/DietrichGebert/ponytail) | 5.4.0 | 7 | Simplificación y auditoría |
| [Modern Web Guidance](https://github.com/GoogleChrome/modern-web-guidance) | 1.0.4 | 2 | Compatibilidad web y extensiones de Chrome |
| [i-have-adhd](https://github.com/ayghri/i-have-adhd/blob/main/INSTALL.md) | 0.5.0 | 1 | Respuestas orientadas a la acción, a pedido |
| [Engram](https://github.com/Gentleman-Programming/engram/tree/main/plugin/codex) | 0.1.5 | 1 | Memoria persistente con el servidor local |

Los recuentos incluyen skills desactivados. [Ver exclusiones y recuento activo](skills.md).

Ejemplos para un chat nuevo:

- `$superpowers:systematic-debugging` Investigá por qué falla este test.
- `$engineering-suite:documentation-and-adrs` Documentá la decisión y sus alternativas.
- `$build-web-apps:frontend-testing-debugging` Revisá este flujo en el navegador.
- `$ponytail:ponytail-review` Buscá formas de simplificar el diff.
- `$i-have-adhd:i-have-adhd` Resumí el próximo paso.

## Instalar en otra máquina

Primero consultá `codex plugin list` y `codex plugin marketplace list`. Omití las entradas ya instaladas. Los comandos resuelven las versiones disponibles en ese momento. La tabla registra las versiones verificadas.

Desde el catálogo de Codex:

```powershell
codex plugin add superpowers@openai-curated-remote
codex plugin add engineering-suite@openai-curated-remote
codex plugin add build-web-apps@openai-curated-remote
codex plugin add caveman@openai-curated-remote
```

Desde los marketplaces de los autores:

```powershell
codex plugin marketplace add DietrichGebert/ponytail --ref main
codex plugin add ponytail@ponytail
codex plugin marketplace add GoogleChrome/modern-web-guidance --ref main
codex plugin add modern-web-guidance@googlechrome
codex plugin marketplace add ayghri/i-have-adhd --ref main
codex plugin add i-have-adhd@i-have-adhd
codex plugin marketplace add Gentleman-Programming/engram --ref main
codex plugin add engram@engram
```

Ponytail y Engram incluyen hooks. Revisá qué ejecutan y qué persisten antes de conceder permisos. La verificación de skills no prueba los hooks. Evitá instalar además una segunda variante de Modern Web Guidance o Engram desde el catálogo remoto.


Para actualizar el catálogo de un autor usá, por ejemplo, `codex plugin marketplace upgrade ponytail`. Comprobá la versión instalada por separado. Para retirar un plugin usá `codex plugin remove ponytail@ponytail`. Para retirar un servidor usá `codex mcp remove context7`. Los registros de plugins y de MCP son independientes.

[Volver a la checklist](README.md) · [Documentación oficial de plugins](https://developers.openai.com/codex/plugins/)
