#!/bin/sh
# Shared by every template: make HOME exist (it may be a freshly mounted, empty directory), go to the
# workdir, then run the command. No tool settings are written here; the sandbox config owns those.
set -e
mkdir -p "$HOME"
cd "${SANDBOX_CWD:-/work}" 2>/dev/null || true
exec "$@"
