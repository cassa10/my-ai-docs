#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Uso: bash install.sh {codex|claude} [--dry-run]\n'
}

case "${1:-}" in
  -h|--help) usage; exit 0 ;;
  codex|claude) profile=$1; shift ;;
  *) usage >&2; exit 2 ;;
esac

dry_run=false
if [[ ${1:-} == --dry-run ]]; then
  dry_run=true
  shift
fi
if (( $# != 0 )); then
  usage >&2
  exit 2
fi

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
if [[ $profile == codex ]]; then
  target_dir=${CODEX_HOME:-"$HOME/.codex"}
else
  target_dir=${CLAUDE_CONFIG_DIR:-"$HOME/.claude"}
fi
if command -v cygpath >/dev/null 2>&1; then
  target_dir=$(cygpath -a -u -- "$target_dir")
fi
umask 077
needs_review=0

render() {
  if [[ $1 == "$repo/setup/claude/settings.template.json" ]]; then
    # La barra de PowerShell se activa por separado en Windows.
    sed '/^  "statusLine": {/,/^  },[[:space:]]*$/d' "$1"
  else
    cat -- "$1"
  fi
}

install_file() {
  local source=$1 destination="$target_dir/$2"
  if [[ -L $destination ]]; then
    printf 'Revisar enlace existente: %s\n' "$destination"
    needs_review=1
  elif [[ -f $destination ]] && cmp -s "$destination" <(render "$source"); then
    printf 'Al día: %s\n' "$destination"
  elif [[ -e $destination ]]; then
    printf 'Conservado, requiere revisión: %s\n' "$destination"
    needs_review=1
  elif $dry_run; then
    printf 'Crearía: %s\n' "$destination"
  else
    mkdir -p -- "$(dirname -- "$destination")"
    (set -o noclobber; render "$source" > "$destination")
    printf 'Creado: %s\n' "$destination"
  fi
}

if [[ $profile == codex ]]; then
  install_file "$repo/setup/codex/AGENTS.template.md" AGENTS.md
  install_file "$repo/setup/codex/config.template.toml" config.toml
  if [[ -s $target_dir/AGENTS.override.md ]]; then
    printf 'Revisá AGENTS.override.md, que tiene prioridad sobre AGENTS.md.\n'
    needs_review=1
  fi
else
  install_file "$repo/setup/claude/AGENTS.md" AGENTS.md
  install_file "$repo/setup/claude/CLAUDE.md" CLAUDE.md
  install_file "$repo/setup/claude/settings.template.json" settings.json
  for agent in explorer implementer researcher reviewer; do
    install_file "$repo/agents/claude/$agent.md" "agents/$agent.md"
  done
  if command -v cygpath >/dev/null 2>&1; then
    install_file "$repo/setup/claude/statusline.ps1" statusline.ps1
  fi
fi

printf 'Completá plugins, MCP y autenticación en setup/%s/README.md.\n' "$profile"
exit "$needs_review"
