#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SCRIPT_NAME="ai-bash-cli"
APP_VERSION="0.1.0"

if [[ -f "$ROOT_DIR/.env" ]]; then
  # shellcheck disable=SC1091
  source "$ROOT_DIR/.env"
fi

# shellcheck source=../lib/utils.sh
source "$ROOT_DIR/lib/utils.sh"

print_help() {
  cat <<'USAGE'
AI Bash CLI Template

Usage: app.sh [command] [options]

Commands:
  greet        Print a friendly greeting (default command)
  version      Print the CLI version
  help         Show this message

Options:
  -n, --name   Name of the person to greet (for greet command)
USAGE
}

greet_command() {
  local name="friend"
  while [[ $# -gt 0 ]]; do
    case "$1" in
      -n|--name)
        name="$2"
        shift 2
        ;;
      *)
        log_warn "Unknown option for greet: $1"
        shift
        ;;
    esac
  done
  log_info "Greeting $name"
  printf '👋 Hello, %s!\n' "$name"
}

main() {
  local command="${1:-greet}"
  shift || true
  case "$command" in
    greet)
      greet_command "$@"
      ;;
    version|--version|-V)
      printf '%s\n' "$APP_VERSION"
      ;;
    help|-h|--help)
      print_help
      ;;
    *)
      log_error "Unknown command: $command"
      print_help
      exit 1
      ;;
  esac
}

main "$@"
