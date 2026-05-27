#!/bin/sh
set -e

PUBLIC_URL=""

if [ -n "${RENDER_EXTERNAL_HOSTNAME:-}" ]; then
  case "$RENDER_EXTERNAL_HOSTNAME" in
    *.*)
      PUBLIC_URL="https://${RENDER_EXTERNAL_HOSTNAME}"
      ;;
    *)
      PUBLIC_URL="https://${RENDER_EXTERNAL_HOSTNAME}.onrender.com"
      ;;
  esac
fi

if [ -n "$PUBLIC_URL" ]; then
  export NEXTAUTH_URL="${NEXTAUTH_URL:-$PUBLIC_URL}"
  export NEXT_PUBLIC_BASE_URL="${NEXT_PUBLIC_BASE_URL:-$PUBLIC_URL}"
fi

exec "$@"
