#!/usr/bin/env bash
set -euo pipefail

DEST_HOST="${1:-tester@192.168.10.11}"
DEST_DIR="${2:-/tmp}"
STAMP="$(date -u +%Y%m%dT%H%M%SZ)"
ARC="/tmp/sre-cfg-${STAMP}.tar.gz"

sudo tar -czf "$ARC" /etc/nginx /var/www/html
sha256sum "$ARC" > "${ARC}.sha256"
scp "$ARC" "${ARC}.sha256" "${DEST_HOST}:${DEST_DIR}/"
echo "Transferred: $ARC"
