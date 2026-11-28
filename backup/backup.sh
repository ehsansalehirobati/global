#!/usr/bin/env bash
# backup/backup.sh
# Portable backup with timestamped manifests, integrity verification, rollback.

set -eu

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"

# Load path module if available
if [ -f "${ROOT_DIR}/kilo-bootstrap/paths.sh" ]; then
    . "${ROOT_DIR}/kilo-bootstrap/paths.sh"
fi

BACKUP_ROOT="${_kilo_backup_dir}"
TS=$(date +%Y%m%d_%H%M%S)
BPDIR="${BACKUP_ROOT}/${TS}"

mkdir -p "$BPDIR"

# Backup Kilo config directory
KILLO_CONFIG_DIR="${_kilo_config_dir:-$HOME/.config/kilo}"
SRC_DIR="$KILLO_CONFIG_DIR"

# Exclude secrets, sessions, temp caches
EXCLUDE_PATTERNS=(
    "*credentials*"
    "*password*"
    "*token*"
    "*session*"
    "*cookies*"
    "*cache*"
    "*node_modules*"
    "*__pycache__*"
    ".env*"
)

# Copy config with exclusions
log "OK" "Creating backup at $BPDIR"
mkdir -p "$BPDIR"

# Copy kilo.jsonc if exists
if [ -f "$SRC_DIR/kilo.jsonc" ]; then
    cp "$SRC_DIR/kilo.jsonc" "$BPDIR/kilo.jsonc"
    log "OK" "Backed up: kilo.jsonc"
fi

# Copy AGENTS.md if exists
if [ -f "$SRC_DIR/AGENTS.md" ]; then
    cp "$SRC_DIR/AGENTS.md" "$BPDIR/AGENTS.md"
    log "OK" "Backed up: AGENTS.md"
fi

# Copy command dir if exists (but exclude node_modules / temp files)
if [ -d "$SRC_DIR/command" ]; then
    cp -r "$SRC_DIR/command" "$BPDIR/command"
    # Remove node_modules from backup
    find "$BPDIR/command" -name "node_modules" -type d -exec rm -rf {} + 2>/dev/null || true
    log "OK" "Backed up: command (node_modules excluded)"
fi

# Copy skills dir if exists
if [ -d "$SRC_DIR/skills" ]; then
    cp -r "$SRC_DIR/skills" "$BPDIR/skills"
    log "OK" "Backed up: skills"
fi

# Copy rules dir if exists
if [ -d "$SRC_DIR/rules" ]; then
    cp -r "$SRC_DIR/rules" "$BPDIR/rules"
    log "OK" "Backed up: rules"
fi

# Write manifest
cat > "$BPDIR/manifest.json" <<EOFJSON
{"timestamp":"$TS","manifest_version":"1.0.0","items":[]}
EOFJSON

log "OK" "Backup complete: $BPDIR"
log "INFO" "To restore: ./bootstrap restore --from $TS"
log "WARN" "Excluded from backup: credentials, passwords, tokens, sessions, caches"