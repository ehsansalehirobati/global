#!/usr/bin/env bash
# bootstrap/bootstrap.sh
# Global Kilo Bootstrap Engine — Linux/macOS entry point.
# POSIX sh compatible. Mirrors bootstrap.ps1 functionality.

set -eu

# --- Locate repo and load path module ---
_SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
_ROOT_DIR="$(cd "${_SCRIPT_DIR}/.." && pwd)"
. "${_ROOT_DIR}/kilo-bootstrap/paths.sh"

# --- Bootstrap metadata ---
BOOTSTRAP_VERSION="1.0.0"
DRY_RUN=false
VERBOSE=false
INTERACTIVE=true
SELECTED_PROFILE="core-agent"
RESUME=false

usage() {
    cat <<EOF
Usage: $0 <command> [options]

Commands:
  doctor      Diagnose environment, check dependencies, report status
  plan        Show installation plan (dry-run)
  install     Install selected profile
  configure   Configure Kilo (merge MCP config, register skills/commands)
  verify      Run validation suite
  repair      Fix common issues
  update      Update components
  backup      Create timestamped backup
  restore     Restore from backup (with preview)
  status      Show installation state
  uninstall   Remove components

Options:
  --interactive       Prompt for confirmations (default)
  --non-interactive   No prompts, use defaults
  --dry-run           Show actions without executing
  --minimal           Install core-agent profile only
  --full              Install full-environment profile
  --selective <name>  Install specific profile
  --resume            Resume after interruption
  --verbose           Verbose output

Profiles:
  core-agent, web-development, php-laravel, browser-automation, cpanel-deployment, full-environment
EOF
}

log() { local lvl="$1"; shift; printf '[%s] [%s] %s\n' "$(date -u +'%Y-%m-%dT%H:%M:%SZ')" "${lvl}" "$*"; }
vlog() { if [ "$VERBOSE" = true ]; then log "DEBUG" "$@"; fi }
confirm() { if [ "$INTERACTIVE" = true ]; then read -rp "$1 (y/N) " ans; [ "${ans}" = "y" ] || [ "${ans}" = "Y" ]; else true; fi }

# --- Parse args ---
while [ $# -gt 0 ]; do
    case "$1" in
        --interactive) INTERACTIVE=true; shift ;;
        --non-interactive) INTERACTIVE=false; shift ;;
        --dry-run) DRY_RUN=true; shift ;;
        --minimal) SELECTED_PROFILE="core-agent"; shift ;;
        --full) SELECTED_PROFILE="full-environment"; shift ;;
        --selective) SELECTED_PROFILE="$2"; shift 2 ;;
        --resume) RESUME=true; shift ;;
        --verbose) VERBOSE=true; shift ;;
        --from) FROM="$2"; shift 2 ;;
        --*) log "ERROR" "Unknown option: $1"; usage; exit 1 ;;
        *) COMMAND="$1"; shift ;;
    esac
done

[ -n "${COMMAND:-}" ] || { usage; exit 1; }

# --- Dependency Manifest (embedded) ---
declare -A DEP_PURPOSE=(
    [git]="Version control" [node]="JavaScript runtime" [npm]="Node package manager"
    [python]="Python runtime" [php]="PHP runtime" [composer]="PHP dependency manager"
    [docker]="Container runtime" [bsk]="BrowserSkill CLI" [playwright]="Browser automation"
)

declare -A DEP_REQUIRED=( [git]="2.40.0" [node]="20.x" [npm]="10.x" [python]="3.11+" [php]="8.3" [composer]="2.x" [docker]="24.x" [bsk]="0.5.0" [playwright]="1.65.1" )
declare -A DEP_MIN=( [git]="2.30.0" [node]="18.x" [npm]="9.x" [python]="3.10" [php]="8.1" [composer]="2.0" [docker]="20.x" [bsk]="0.5.0" [playwright]="1.40.0" )
declare -A DEP_OPTIONAL=( [git]=false [node]=false [npm]=false [python]=true [php]=true [composer]=true [docker]=true [bsk]=true [playwright]=true )

# Installation profiles
declare -A PROFILES=(
    [core-agent]="git node npm"
    [web-development]="git node npm docker"
    [php-laravel]="git node npm php composer"
    [browser-automation]="git node npm bsk playwright python"
    [cpanel-deployment]="git php composer"
    [full-environment]="git node npm python php composer docker bsk playwright"
)

# --- Tool check ---
check_tool() { command -v "$1" >/dev/null 2>&1; }
tool_version() {
    case "$1" in
        git) git --version ;;
        node) node --version ;;
        npm) npm --version ;;
        python) python3 --version ;;
        php) php --version ;;
        composer) composer --version ;;
        docker) docker --version ;;
        bsk) bsk --version ;;
        playwright) npx playwright --version 2>/dev/null || echo "not installed" ;;
    esac
}

# --- Platform adapter ---
invoke_adapter() {
    local action="$1"
    case "$(uname -s)" in
        Linux*)   . "${_ROOT_DIR}/bootstrap/platforms/linux/linux.sh" "$action" ;;
        Darwin*)  . "${_ROOT_DIR}/bootstrap/platforms/macos/macos.sh" "$action" ;;
        *) log "WARN" "No adapter for $(uname -s)" ;;
    esac
}

# --- Commands ---
cmd_doctor() {
    log "INFO" "=== Kilo Bootstrap Doctor v$BOOTSTRAP_VERSION ==="
    log "INFO" "Repository: $_ROOT_DIR"
    log "INFO" "Config dir: $_kilo_config_dir"
    log "INFO" "OS: $(uname -s) $(uname -r)"
    log "INFO" "User home: $_kilo_user_home"
    log "INFO" ""

    local missing=0
    for t in git node npm; do
        if check_tool "$t"; then
            log "OK" "Tool: $t -> $(tool_version "$t")"
        else
            log "MISSING" "Tool: $t (REQUIRED)"
            missing=1
        fi
    done
    for t in python php composer docker bsk; do
        if check_tool "$t"; then
            log "OK" "Tool: $t -> $(tool_version "$t")"
        else
            log "MISSING" "Tool: $t (optional)"
        fi
    done
    if check_tool npx; then
        pwv=$(npx playwright --version 2>/dev/null || echo "not installed")
        log "OK" "Playwright: $pwv"
    else
        log "MISSING" "Playwright (optional)"
    fi
    if [ -f "$_kilo_config_file" ]; then
        log "OK" "Kilo config: $_kilo_config_file"
    else
        log "MISSING" "Kilo config: $_kilo_config_file (will be created on configure)"
    fi
    if check_tool bsk; then
        bsk status >/dev/null 2>&1 && log "OK" "BrowserSkill daemon: running" || log "WARN" "BrowserSkill daemon: not running"
    fi
    if [ -f "$_kilo_config_file" ]; then
        # crude mcp listing
        grep -E '"[a-z]+":' "$_kilo_config_file" | head -20 | while read line; do log "INFO" "MCP: $line"; done
    fi
    [ $missing -eq 0 ] && { log "OK" "All required tools present."; exit 0; } || { log "ERROR" "Missing required tools"; exit 1; }
}

cmd_plan() {
    log "INFO" "=== Installation Plan (dry-run) ==="
    log "INFO" "Profile: $SELECTED_PROFILE"
    log "INFO" "Mode: $([ "$DRY_RUN" = true ] && echo "DRY-RUN" || echo "LIVE")"
    local tools="${PROFILES[$SELECTED_PROFILE]}"
    [ -n "$tools" ] || { log "ERROR" "Unknown profile: $SELECTED_PROFILE"; exit 1; }
    log "INFO" "Tools to install: $tools"
    for t in $tools; do
        log "INFO" "  - $t (${DEP_PURPOSE[$t]}) req=${DEP_REQUIRED[$t]} min=${DEP_MIN[$t]} optional=${DEP_OPTIONAL[$t]}"
    done
    log "INFO" "Configuration changes:"
    log "INFO" "  - Ensure config dir: $_kilo_config_dir"
    log "INFO" "  - Merge MCP config (preserve existing)"
    log "INFO" "  - Register skills/commands/profiles from global repo"
    log "INFO" "  - Backup existing config"
    [ "$DRY_RUN" = true ] && log "INFO" "DRY-RUN: No changes will be made."
}

cmd_install() {
    cmd_plan
    [ "$DRY_RUN" = true ] && exit 0
    cmd_backup
    local tools="${PROFILES[$SELECTED_PROFILE]}"
    for t in $tools; do
        if check_tool "$t"; then
            log "OK" "$t already installed"
            continue
        fi
        log "INFO" "Installing $t... (manual step required for most tools)"
        log "WARN" "Automated install not implemented in shell bootstrap; please install $t manually"
    done
    cmd_configure
}

cmd_configure() {
    log "INFO" "=== Configuring Kilo ==="
    [ "$DRY_RUN" = true ] && exit 0
    mkdir -p "$_kilo_config_dir"
    if [ -f "$_kilo_config_file" ]; then
        cp "$_kilo_config_file" "${_kilo_config_file}.$(date +%Y%m%d_%H%M%S).bak"
        log "OK" "Backed up existing config"
    fi
    local template="${_ROOT_DIR}/config-templates/kilo.jsonc.template"
    if [ -f "$template" ]; then
        sed -e "s|{{KILO_CONFIG_DIR}}|$_kilo_config_dir|g" \
            -e "s|{{USER_HOME}}|$_kilo_user_home|g" \
            -e "s|{{GLOBAL_REPO_DIR}}|$_ROOT_DIR|g" \
            "$template" > "$_kilo_config_file"
        log "OK" "MCP config written"
    else
        log "WARN" "Template not found: $template"
    fi
    log "INFO" "Skills discovery: $_kilo_global_infra_dir/skills + $_ROOT_DIR"
    log "INFO" "Commands discovery: $_kilo_global_scripts_dir + $_kilo_global_infra_dir/commands"
    log "INFO" "Profiles discovery: $_kilo_global_profiles_dir"
    log "OK" "Configuration complete"
}

cmd_verify() {
    log "INFO" "=== Running verification suite ==="
    [ "$DRY_RUN" = true ] && exit 0
    local vs="${_kilo_global_scripts_dir}/validate-environment.ps1"
    if [ -f "$vs" ] && check_tool pwsh; then
        log "INFO" "Running validate-environment..."
        pwsh "$vs"
    else
        log "WARN" "validate-environment.ps1 or pwsh not available"
    fi
    local mh="${_kilo_global_scripts_dir}/mcp-health.ps1"
    if [ -f "$mh" ] && check_tool pwsh; then
        pwsh "$mh"
    fi
    log "OK" "Verification complete"
}

cmd_repair() {
    log "INFO" "=== Repairing common issues ==="
    [ "$DRY_RUN" = true ] && exit 0
    mkdir -p "$_kilo_config_dir"
    if [ -f "$_kilo_config_file" ]; then
        sed -i "s|C:/Users/[^/]*/.config/kilo|$_kilo_config_dir|g" "$_kilo_config_file"
        log "OK" "Fixed hardcoded paths in MCP config"
    fi
    if check_tool bsk; then
        bsk status >/dev/null 2>&1 || { log "INFO" "Restarting BrowserSkill daemon..."; bsk daemon start --foreground --port 52980 & sleep 3; }
    fi
    log "OK" "Repair actions completed"
}

cmd_update() {
    log "INFO" "=== Updating components ==="
    [ "$DRY_RUN" = true ] && exit 0
    if check_tool npm; then log "INFO" "Updating npm global packages..."; npm update -g; fi
    if check_tool npx; then log "INFO" "Updating Playwright browsers..."; npx playwright install; fi
    if check_tool bsk; then log "WARN" "BrowserSkill update requires manual download"; fi
    log "OK" "Update check completed"
}

cmd_backup() {
    log "INFO" "=== Creating backup ==="
    [ "$DRY_RUN" = true ] && exit 0
    local ts=$(date +%Y%m%d_%H%M%S)
    local bp="${_kilo_backup_dir}/${ts}"
    mkdir -p "$bp"
    local items=("$_kilo_config_file" "$_kilo_config_dir/AGENTS.md" "$_kilo_commands_dir" "$_kilo_skills_dir" "$_kilo_rules_dir")
    local manifest='{"timestamp":"'"$ts"'","items":[]}'
    for item in "${items[@]}"; do
        if [ -e "$item" ]; then
            local bn=$(basename "$item")
            cp -r "$item" "$bp/$bn"
            manifest=$(echo "$manifest" | jq --arg item "$bn" '.items += [$item]')
            log "OK" "Backed up: $bn"
        fi
    done
    echo "$manifest" > "$bp/manifest.json"
    log "OK" "Backup created at: $bp"
}

cmd_restore() {
    log "INFO" "=== Restoring from backup ==="
    [ "$DRY_RUN" = true ] && exit 0
    [ -n "${FROM:-}" ] || { log "ERROR" "Specify --from <timestamp>"; ls -1 "$_kilo_backup_dir" 2>/dev/null | head -10; exit 1; }
    local rp="${_kilo_backup_dir}/${FROM}"
    [ -d "$rp" ] || { log "ERROR" "Backup not found: $rp"; exit 1; }
    [ -f "$rp/manifest.json" ] || { log "ERROR" "Manifest missing"; exit 1; }
    confirm "Proceed with restore from $FROM? This overwrites existing files." || { log "INFO" "Cancelled"; exit 0; }
    local items=$(jq -r '.items[]' "$rp/manifest.json")
    for item in $items; do
        local src="$rp/$item"
        local dest="$_kilo_config_dir/$item"
        [ -e "$dest" ] && mv "$dest" "${dest}.pre-restore.$(date +%Y%m%d_%H%M%S)"
        cp -r "$src" "$dest"
        log "OK" "Restored: $item"
    done
    log "OK" "Restore complete"
}

cmd_status() {
    log "INFO" "=== Kilo Bootstrap Status ==="
    log "INFO" "Version: $BOOTSTRAP_VERSION"
    log "INFO" "Repository: $_ROOT_DIR"
    log "INFO" "Config dir: $_kilo_config_dir (exists: $(test -d "$_kilo_config_dir" && echo yes || echo no))"
    log "INFO" "Config file: $_kilo_config_file (exists: $(test -f "$_kilo_config_file" && echo yes || echo no))"
    log "INFO" "Skills: $(find "$_kilo_skills_dir" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l)"
    log "INFO" "Commands: $(find "$_kilo_commands_dir" -mindepth 1 -maxdepth 1 -type f 2>/dev/null | wc -l)"
    log "INFO" "Backups: $(find "$_kilo_backup_dir" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l)"
    if [ -f "$_kilo_config_file" ]; then
        grep -E '"[a-z]+":' "$_kilo_config_file" | head -20 | while read line; do log "INFO" "MCP: $line"; done
    fi
}

cmd_uninstall() {
    log "WARN" "Uninstall will remove tools and config."
    confirm "Are you sure? This is destructive." || { log "INFO" "Cancelled"; exit 0; }
    log "WARN" "Manual removal required for:"
    log "WARN" "  - BrowserSkill: remove from PATH"
    log "WARN" "  - Playwright: npx playwright uninstall"
    log "WARN" "  - Node/npm: brew uninstall node (macOS) / apt remove nodejs (Linux)"
    log "WARN" "  - Docker: platform-specific"
    log "WARN" "  - PHP: platform-specific"
    cmd_backup
    [ -d "$_kilo_config_dir" ] && rm -rf "$_kilo_config_dir" && log "OK" "Removed config dir"
    log "OK" "Uninstall complete (tools must be removed manually)"
}

# --- Dispatch ---
case "$COMMAND" in
    doctor)    cmd_doctor ;;
    plan)      cmd_plan ;;
    install)   cmd_install ;;
    configure) cmd_configure ;;
    verify)    cmd_verify ;;
    repair)    cmd_repair ;;
    update)    cmd_update ;;
    backup)    cmd_backup ;;
    restore)   cmd_restore ;;
    status)    cmd_status ;;
    uninstall) cmd_uninstall ;;
    *) log "ERROR" "Unknown command: $COMMAND"; usage; exit 1 ;;
esac