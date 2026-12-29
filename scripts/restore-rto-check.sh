#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="${1:-/tmp}"
RESTORE_DIR="${2:-/tmp/sre-restore-test}"
LATEST_ARC="$(ls -t "${SRC_DIR}"/sre-cfg-*.tar.gz | head -n 1)"

T0="$(date +%s)"
sha256sum -c "${LATEST_ARC}.sha256"
mkdir -p "$RESTORE_DIR"
tar -xzf "$LATEST_ARC" -C "$RESTORE_DIR"
echo "RTO check: $(( $(date +%s) - T0 ))s"
