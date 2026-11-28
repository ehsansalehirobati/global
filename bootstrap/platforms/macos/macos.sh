#!/usr/bin/env bash
# bootstrap/platforms/macos/macos.sh
# Platform adapter for macOS-specific bootstrap operations.
# POSIX sh compatible.

set -eu

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/../../.." && pwd)"

# Load path module if available
if [ -f "${ROOT_DIR}/kilo-bootstrap/paths.sh" ]; then
    . "${ROOT_DIR}/kilo-bootstrap/paths.sh"
fi

_ACTION="${1:-}"
_PARAMS="${2:-}"

invoke_platform_adapter() {
    local action="$1"
    case "$action" in
        detect-ssh)
            if command -v ssh >/dev/null 2>&1; then
                log "OK" "OpenSSH client detected on macOS (built-in)"
            else
                log "WARN" "OpenSSH client not found (unexpected on macOS)"
            fi
            ;;
        detect-sftp)
            if command -v sftp >/dev/null 2>&1; then
                log "OK" "SFTP client detected on macOS (built-in)"
            else
                log "WARN" "SFTP not found (unexpected on macOS)"
            fi
            ;;
        detect-homebrew)
            if command -v brew >/dev/null 2>&1; then
                log "OK" "Homebrew detected: $(brew --version | head -1)"
            else
                log "WARN" "Homebrew not found; install: /bin/bash -c \"$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
            fi
            ;;
        resolve-path)
            local path="${_kilo_config_dir:-$HOME/.config/kilo}"
            log "OK" "Resolved KILO_CONFIG_DIR: $path"
            ;;
        list-skills)
            if [ -d "$_kilo_skills_dir" ]; then
                find "$_kilo_skills_dir" -mindepth 1 -maxdepth 1 -type d | while read d; do
                    log "INFO" "Skill: $(basename "$d")"
                done
            else
                log "WARN" "Skills dir not found: $_kilo_skills_dir"
            fi
            ;;
        list-commands)
            if [ -d "$_kilo_commands_dir" ]; then
                find "$_kilo_commands_dir" -mindepth 1 -maxdepth 1 -type f | while read f; do
                    log "INFO" "Command: $(basename "$f")"
                done
            else
                log "WARN" "Commands dir not found: $_kilo_commands_dir"
            fi
            ;;
        *)
            log "WARN" "Unknown platform adapter action: $action"
            ;;
    esac
}

log() { printf '[%s] [%s] %s\n' "$(date -u +'%Y-%m-%dT%H:%M:%SZ')" "$1" "$2"; }

if [ "$_ACTION" != "" ]; then
    invoke_platform_adapter "$_ACTION"
fi