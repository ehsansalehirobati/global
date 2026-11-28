#!/usr/bin/env bash
# kilo-bootstrap/paths.sh
# Centralized dynamic path-resolution module for the Global Kilo portability layer.
# POSIX sh compatible. Source-friendly (no exports needed).
#
# All path resolution is derived from runtime environment variables
# ($HOME, $XDG_CONFIG_HOME, $TEMP, $TMP) and the location of this script
# (repository root detection).

set -eu

# --- Discover repository root ---
_kilo_bootstrap_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
_kilo_root_dir="$(cd "${_kilo_bootstrap_dir}/.." && pwd)"

# --- Discover user home (dynamic, never hardcoded) ---
_kilo_user_home="${HOME:-/home/$(whoami 2>/dev/null || echo unknown)}"

# --- XDG config dir support ---
_xdg_config_home="${XDG_CONFIG_HOME:-${_kilo_user_home}/.config}"

# --- Kilo configuration directory (OS-dependent, dynamic) ---
_kilo_config_dir="${_xdg_config_home}/kilo"

# --- Derived Kilo directories ---
_kilo_skills_dir="${_kilo_config_dir}/skills"
_kilo_commands_dir="${_kilo_config_dir}/command"
_kilo_rules_dir="${_kilo_config_dir}/rules"
_kilo_mcp_servers_dir="${_kilo_config_dir}/mcp-servers"
_kilo_config_file="${_kilo_config_dir}/kilo.jsonc"

# --- Global repository locations ---
_kilo_global_repo_dir="${_kilo_root_dir}"
_kilo_global_profiles_dir="${_kilo_root_dir}/project-profiles"
_kilo_global_templates_dir="${_kilo_root_dir}/templates"
_kilo_global_scripts_dir="${_kilo_root_dir}/scripts"
_kilo_global_docs_dir="${_kilo_root_dir}/docs"
_kilo_global_infra_dir="${_kilo_root_dir}/infrastructure"

# --- Temporary / cache directories ---
_kilo_temp_dir="${TMPDIR:-${TEMP:-/tmp}}"
_kilo_cache_dir="${_kilo_temp_dir}/kilo-cache"
_kilo_backup_dir="${_kilo_user_home}/KiloResources/backups"

# --- Browser executable discovery (platform-aware) ---
get_kilo_browser_executable() {
    local browser_name="${1:-chrome}"
    local candidates=""

    case "$(uname -s)" in
        Linux*|Darwin*|CYGWIN*|MINGW*|MSYS*)
            candidates="${browser_name}"
            case "${browser_name}" in
                chrome)   candidates="${candidates} google-chrome google-chrome-stable chromium chromium-browser /usr/bin/google-chrome /usr/bin/google-chrome-stable /usr/bin/chromium /usr/bin/chromium-browser" ;;
                edge)     candidates="${candidates} microsoft-edge edge" ;;
                chromium) candidates="${candidates} chromium chromium-browser" ;;
            esac
            ;;
    esac

    for c in ${candidates}; do
        if command -v "${c}" >/dev/null 2>&1; then
            command -v "${c}"
            return 0
        fi
    done
    return 1
}

get_kilo_tool_command() {
    local tool_name="${1}"
    if command -v "${tool_name}" >/dev/null 2>&1; then
        command -v "${tool_name}"
        return 0
    fi
    return 1
}

# --- Export for sourced scripts ---
# (variables are available in caller's scope after sourcing)
# Functions are available after sourcing.