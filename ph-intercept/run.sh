#!/bin/sh
set -e

OPTIONS_FILE="/data/options.json"

# Supervisor writes /data/options.json mode 600 owned by root, but the
# upstream image runs as uid 1000. Read it here as root, export it as env
# vars (ph-intercept's own config format), then drop to uid 1000 to exec
# the upstream CMD.
read_option() {
  python3 - "$OPTIONS_FILE" "$1" "$2" <<'PY'
import json
import sys

path, key, default = sys.argv[1], sys.argv[2], sys.argv[3]
try:
    with open(path, "r", encoding="utf-8") as f:
        data = json.load(f)
except Exception:
    print(default)
    raise SystemExit(0)

value = data.get(key, default)
if value in (None, ""):
    value = default
print(value)
PY
}

export BLOCKER_URL="$(read_option blocker_url '')"
export BLOCKER_PASSWORD="$(read_option blocker_password '')"
export BLOCKER_USERNAME="$(read_option blocker_username '')"
export BLOCKER_TOKEN="$(read_option blocker_token '')"
export BLOCKER_TYPE="$(read_option blocker_type '')"
export BLOCKER_VERIFY_SSL="$(read_option blocker_verify_ssl 'true')"
export BLOCKER2_URL="$(read_option blocker2_url '')"
export BLOCKER2_PASSWORD="$(read_option blocker2_password '')"
export BLOCKER2_USERNAME="$(read_option blocker2_username '')"
export BLOCKER2_TOKEN="$(read_option blocker2_token '')"
export BLOCKER2_TYPE="$(read_option blocker2_type '')"
export BLOCKER2_VERIFY_SSL="$(read_option blocker2_verify_ssl 'true')"
export RETURN_URL="$(read_option return_url '')"
export BG_MODE="$(read_option bg_mode 'starfield')"
export SKY_PRESET="$(read_option sky_preset 'summer_triangle')"
export BG_IMAGE="$(read_option bg_image '')"
export READ_ONLY="$(read_option read_only 'false')"
export HIDE_CLIENT="$(read_option hide_client 'false')"
export HIDE_DOMAIN="$(read_option hide_domain 'false')"
export LOG_LEVEL="$(read_option log_level 'info')"

chown -R 1000:1000 /app/data 2>/dev/null || true

# The final image has apk (and su-exec/gosu) stripped out for size, but keeps
# python3 for the app itself, so use it to drop from root to uid 1000 before
# exec'ing the upstream CMD.
exec python3 -c '
import os, sys
os.setgroups([])
os.setgid(1000)
os.setuid(1000)
os.execvp(sys.argv[1], sys.argv[1:])
' "$@"
