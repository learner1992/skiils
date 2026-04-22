#!/usr/bin/env bash
set -euo pipefail

# Install script for openapi-enterprise-unified skill
# Usage:
#   ./install_unified_skill.sh
#   ./install_unified_skill.sh /path/to/skills

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="${SCRIPT_DIR}/skills/openapi-enterprise-unified"
TARGET_ROOT="${1:-$HOME/.claude/skills}"
TARGET_DIR="${TARGET_ROOT%/}/openapi-enterprise-unified"

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "[ERROR] Source skill directory not found: $SOURCE_DIR"
  exit 1
fi

if [[ ! -f "$SOURCE_DIR/SKILL.md" ]]; then
  echo "[ERROR] SKILL.md missing in source directory"
  exit 1
fi

if [[ ! -f "$SOURCE_DIR/api_manifest.json" ]]; then
  echo "[ERROR] api_manifest.json missing in source directory"
  exit 1
fi

mkdir -p "$TARGET_ROOT"

# Overwrite by default for frequent test installs
if [[ -d "$TARGET_DIR" ]]; then
  rm -rf "$TARGET_DIR"
fi

cp -R "$SOURCE_DIR" "$TARGET_DIR"

echo "[OK] Installed unified skill to: $TARGET_DIR"
echo "[OK] Included files:"
echo "      - SKILL.md"
echo "      - api_manifest.json"
echo
echo "If your local skills path is different, rerun with:"
echo "  ./install_unified_skill.sh /your/actual/skills/path"
