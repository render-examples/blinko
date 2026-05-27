#!/bin/sh
set -e

if [ -n "${RENDER_EXTERNAL_URL:-}" ]; then
  export NEXTAUTH_URL="${NEXTAUTH_URL:-$RENDER_EXTERNAL_URL}"
  export NEXT_PUBLIC_BASE_URL="${NEXT_PUBLIC_BASE_URL:-$RENDER_EXTERNAL_URL}"
fi

exec "$@"
