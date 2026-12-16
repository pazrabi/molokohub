#!/bin/bash
# Выкладка оболочки Molokohub с Mac.
set -euo pipefail
cd "$(dirname "$0")/.."

remote_script=$(cat <<'REMOTE'
set -eu
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
tar -x -C "$stage"

install -d -m 0755 /opt/molokohub/public
for file in app.js style.css index.html; do
    target="/opt/molokohub/public/$file"
    pending=$(mktemp "$target.XXXXXX")
    install -m 0644 "$stage/$file" "$pending"
    mv -f "$pending" "$target"
done
REMOTE
)

COPYFILE_DISABLE=1 tar --no-xattrs -cf - -C public app.js style.css index.html | ssh -o IdentitiesOnly=yes -o BatchMode=yes -o StrictHostKeyChecking=yes -o ConnectTimeout=10 \
    -i "${MOLOKOHUB_SSH_KEY:-$HOME/.ssh/aeza_pool}" \
    "${MOLOKOHUB_SSH_HOST:?Set MOLOKOHUB_SSH_HOST}" "$remote_script"
