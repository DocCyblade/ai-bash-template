#!/usr/bin/env bash

# shellcheck shell=bash

set -euo pipefail

SCRIPT_NAME="${SCRIPT_NAME:-app}" # allow override when sourced
LOG_LEVEL="${LOG_LEVEL:-INFO}"

_log_ts() {
  date +"%Y-%m-%dT%H:%M:%S%z"
}

_log() {
  local level="$1"; shift
  local msg="$*"
  printf '%s [%s] %s: %s\n' "$(_log_ts)" "$SCRIPT_NAME" "$level" "$msg"
}

log_debug() {
  if [[ "$LOG_LEVEL" == "DEBUG" ]]; then
    _log "DEBUG" "$*"
  fi
}

log_info() {
  _log "INFO" "$*"
}

log_warn() {
  _log "WARN" "$*"
}

log_error() {
  _log "ERROR" "$*" >&2
}

abort() {
  log_error "$*"
  exit 1
}
