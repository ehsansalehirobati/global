#!/usr/bin/env bash
# install-global.sh - Portable installer for the Global Kilo environment (Linux / macOS).
#
# STATUS: NOT VERIFIED. This script has been authored but NOT executed on a real
# Linux or macOS machine. Treat results as unvalidated until run and confirmed there.
#
# Usage (inside the cloned repo):
#   ./install-global.sh
# Usage (clone from a remote first):
#   ./install-global.sh --repo-url https://github.com/<you>/global.git
#
# Non-destructive: existing config, AGENTS.md, skills and commands are never deleted.
# Missing items are added. A conflicting AGENTS.md is written to AGENTS.global.md.

set -euo pipefail

REPO_URL=""
INSTALL_DIR="${HOME}/Documents/GitHub/global"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

log() { printf '[%s] [%s] %s\n' "$(date +%H:%M:%S)" "$1" "$2"; }

while [ $# -gt 0 ]; do
  case "$1" in
    --repo-url) REPO_URL="$2"; shift 2 ;;
    --install-dir) INSTALL_DIR="$2"; shift 2 ;;
    *) log "WARN" "Unknown argument: $1"; shift ;;
  esac
done

log "INFO" "Global Kilo portable installer (bash) starting"
log "INFO" "STATUS: NOT VERIFIED on Linux/macOS"

# --- OS + tools ---
OS="$(uname -s)"
log "INFO" "OS: ${OS}"
if ! command -v git >/dev/null 2>&1; then
  log "ERROR" "git not found. Install git first (apt/brew) and re-run."
  exit 1
fi
log "OK" "$(git --version)"

# --- Resolve repo root ---
if [ -n "${REPO_URL}" ]; then
  if [ ! -f "${INSTALL_DIR}/bootstrap/bootstrap.ps1" ]; then
    if [ -e "${INSTALL_DIR}" ]; then
      log "ERROR" "Target exists but is not a Global repo: ${INSTALL_DIR}"
      exit 1
    fi
    mkdir -p "$(dirname "${INSTALL_DIR}")"
    log "INFO" "Cloning into ${INSTALL_DIR}"
    git clone "${REPO_URL}" "${INSTALL_DIR}"
  fi
  ROOT="${INSTALL_DIR}"
fi

if [ ! -d "${ROOT}/infrastructure/skills" ]; then
  log "ERROR" "infrastructure/skills not found under ${ROOT}. Run from inside the repo or pass --repo-url."
  exit 1
fi
log "OK" "Repository root: ${ROOT}"

CFG_DIR="${HOME}/.config/kilo"
SKILLS_DIR="${CFG_DIR}/skills"
CMDS_DIR="${CFG_DIR}/command"
mkdir -p "${SKILLS_DIR}" "${CMDS_DIR}"

# --- Config (non-destructive) ---
if [ ! -f "${CFG_DIR}/kilo.jsonc" ]; then
  if [ -f "${ROOT}/config-templates/kilo.full.jsonc.template" ]; then
    sed -e "s|{{KILO_CONFIG_DIR_FWD}}|${CFG_DIR}|g" \
        -e "s|{{USER_HOME_FWD}}|${HOME}|g" \
        "${ROOT}/config-templates/kilo.full.jsonc.template" > "${CFG_DIR}/kilo.jsonc"
    log "OK" "Full config written: ${CFG_DIR}/kilo.jsonc"
  else
    log "WARN" "Full config template not found; skipping config creation"
  fi
else
  log "INFO" "Existing kilo.jsonc kept (not overwritten)"
fi

# --- Skills (add-only) ---
added=0
for d in "${ROOT}"/infrastructure/skills/*/; do
  [ -d "$d" ] || continue
  name="$(basename "$d")"
  if [ ! -d "${SKILLS_DIR}/${name}" ]; then
    cp -R "$d" "${SKILLS_DIR}/${name}"
    added=$((added+1))
  fi
done
log "OK" "Skills installed: added=${added}"

# --- Commands (add-only) ---
cadded=0
for f in "${ROOT}"/infrastructure/commands/*.md; do
  [ -f "$f" ] || continue
  name="$(basename "$f")"
  if [ ! -f "${CMDS_DIR}/${name}" ]; then
    cp "$f" "${CMDS_DIR}/${name}"
    cadded=$((cadded+1))
  fi
done
log "OK" "Commands installed: added=${cadded}"

# --- AGENTS.md (non-destructive) ---
if [ -f "${ROOT}/config-templates/AGENTS.md" ]; then
  if [ ! -f "${CFG_DIR}/AGENTS.md" ]; then
    cp "${ROOT}/config-templates/AGENTS.md" "${CFG_DIR}/AGENTS.md"
    log "OK" "AGENTS.md installed"
  else
    if cmp -s "${ROOT}/config-templates/AGENTS.md" "${CFG_DIR}/AGENTS.md"; then
      log "INFO" "AGENTS.md already current"
    else
      cp "${ROOT}/config-templates/AGENTS.md" "${CFG_DIR}/AGENTS.global.md"
      log "WARN" "Existing AGENTS.md differs; wrote AGENTS.global.md (merge manually)"
    fi
  fi
fi

log "OK" "Installation finished (NOT VERIFIED on this OS)"
log "INFO" "Run verification manually: review ${SKILLS_DIR} and ${CMDS_DIR}"
exit 0
