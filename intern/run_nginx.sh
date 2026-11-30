#!/bin/sh
set -eu

SCRIPT_DIR=${0%/*}
if [ "$SCRIPT_DIR" = "$0" ]; then
  SCRIPT_DIR=.
fi
SITE_DIR="$(CDPATH= cd -- "$SCRIPT_DIR/site" && pwd)"

# Git Bash: giữ nguyên đường dẫn bên trong container.
MOUNT_SOURCE=$SITE_DIR
if command -v cygpath >/dev/null 2>&1; then
  MOUNT_SOURCE="$(cygpath -w "$SITE_DIR")"
  export MSYS_NO_PATHCONV=1
fi

docker rm -f web-tinh >/dev/null 2>&1 || true
docker run -d \
  --name web-tinh \
  --restart unless-stopped \
  -p 8081:80 \
  -v "$MOUNT_SOURCE:/usr/share/nginx/html:ro" \
  nginx:1.27-alpine
