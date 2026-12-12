#!/usr/bin/env bash
# report invoca las comprobaciones por nombre.
# shellcheck disable=SC2329
set -euo pipefail

usage() {
  printf 'Uso: bash doctor.sh {codex|claude}\n'
}

case "${1:-}" in
  -h|--help) usage; exit 0 ;;
  codex|claude) profile=$1 ;;
  *) usage >&2; exit 2 ;;
esac
if (( $# != 1 )); then
  usage >&2
  exit 2
fi

issues=0
report() {
  local label=$1
  shift
  if "$@" >/dev/null 2>&1; then
    printf 'OK  %s\n' "$label"
  else
    printf 'REVISAR  %s\n' "$label"
    issues=1
  fi
}

mcp_enabled() {
  local result
  result=$(codex mcp get "$1" 2>/dev/null) &&
    grep -Eq '^[[:space:]]*enabled: true[[:space:]]*$' <<< "$result"
}

plugin_enabled() {
  printf '%s\n' "$plugin_list" |
    awk -v id="$1" '$1 == id && $2 == "installed," && $3 == "enabled" { found = 1 } END { exit !found }'
}

only_claude_import() {
  [[ $(tr -d '\r' < "$1") == '@AGENTS.md' ]]
}

agents_disabled() {
  awk '
    /^[[:space:]]*\[/ { agents = ($0 ~ /^[[:space:]]*\[agents\][[:space:]]*(#.*)?$/) }
    agents && /^[[:space:]]*enabled[[:space:]]*=[[:space:]]*false[[:space:]]*(#.*)?$/ { found = 1 }
    END { exit !found }
  ' "$1"
}

if [[ $profile == codex ]]; then
  target_dir=${CODEX_HOME:-"$HOME/.codex"}
else
  target_dir=${CLAUDE_CONFIG_DIR:-"$HOME/.claude"}
fi
if command -v cygpath >/dev/null 2>&1; then
  target_dir=$(cygpath -a -u -- "$target_dir")
fi

report 'Git disponible' git --version
report 'Motor Docker disponible' docker version --format '{{.Server.Version}}'
report 'Engram disponible' engram version
report 'AGENTS.md de usuario presente' test -s "$target_dir/AGENTS.md"

if [[ $profile == codex ]]; then
  report 'CLI de Codex disponible' codex --version
  report 'Sesión CLI de Codex iniciada' codex login status
  report 'Subagentes deshabilitados en el config.toml de usuario' agents_disabled "$target_dir/config.toml"
  if [[ -s $target_dir/AGENTS.override.md ]]; then
    printf 'REVISAR  AGENTS.override.md tiene prioridad\n'
    issues=1
  fi
  report 'Configuración MCP de Codex legible' codex mcp list
  for name in engram context7; do
    report "MCP $name habilitado en Codex" mcp_enabled "$name"
  done
  if plugin_list=$(codex plugin list 2>/dev/null); then
    for plugin in superpowers@openai-curated-remote engineering-suite@openai-curated-remote \
      build-web-apps@openai-curated-remote caveman@openai-curated-remote ponytail@ponytail \
      modern-web-guidance@googlechrome i-have-adhd@i-have-adhd engram@engram; do
      report "Plugin $plugin habilitado" plugin_enabled "$plugin"
    done
  else
    printf 'REVISAR  Inventario de plugins de Codex\n'
    issues=1
  fi

  project=$(git rev-parse --show-toplevel 2>/dev/null || pwd -P)
  if command -v cygpath >/dev/null 2>&1; then
    project=$(cygpath -a -u -- "$project")
  fi
  if [[ -f $project/.codex/config.toml ]]; then
    (
      cd -- "$project"
      if grep -Eq '^[[:space:]]*\[mcp_servers\.codegraph\]' .codex/config.toml; then
        report 'MCP CodeGraph habilitado en el proyecto (revisá la confianza de la carpeta en Codex)' mcp_enabled codegraph
        report 'Índice local de CodeGraph presente' test -s .codegraph/codegraph.db
      fi
      if mcp_enabled playwright; then
        printf 'OK  Playwright habilitado en el proyecto. Probá la conexión con la web levantada.\n'
      fi
      exit "$issues"
    ) || issues=1
  fi
else
  report 'CLI de Claude Code disponible' claude --version
  report 'Sesión CLI de Claude Code iniciada' claude auth status
  report 'CLAUDE.md importa @AGENTS.md' only_claude_import "$target_dir/CLAUDE.md"
  report 'settings.json de usuario presente' test -s "$target_dir/settings.json"
  for agent in explorer implementer researcher reviewer; do
    report "Agente $agent presente" test -s "$target_dir/agents/$agent.md"
  done
fi

printf 'Verificá plugins y conexiones en una sesión nueva. Ver setup/%s/README.md.\n' "$profile"
exit "$issues"
