#!/usr/bin/env bash
# dev-tunnel.sh — run the local stack behind a public HTTPS origin, for the
# flows localhost cannot host: OAuth redirects, provider webhooks, mobile
# devices hitting your machine.
#
# Template. Fill the {{placeholders}}; the shape works with ngrok,
# cloudflared, or any tunnel that gives you a stable reserved domain.
#
# Two rules this script encodes:
#   1. A RESERVED domain per developer — random tunnel URLs mean re-registering
#      the OAuth callback with the provider on every run.
#   2. The app must run with APP_URL set to the TUNNEL origin — an OAuth
#      redirect registered for the tunnel while the app thinks it lives on
#      localhost fails in ways that look like provider bugs.

set -euo pipefail
cd "$(dirname "$0")"

TUNNEL_DOMAIN="{{your-reserved-domain.example.dev}}"
APP_PORT="{{3000}}"
APP_URL="https://$TUNNEL_DOMAIN"

# ── preflight ────────────────────────────────────────────────────────────────
command -v {{ngrok}} >/dev/null || {
  echo "tunnel binary not installed" >&2; exit 1
}

# Warn on APP_URL drift between .env and the tunnel — the #1 source of
# "OAuth broke locally": the provider redirects to one origin while the app
# validates against another.
env_app_url=$(grep -E '^APP_URL=' .env 2>/dev/null | cut -d= -f2- || true)
if [ -n "$env_app_url" ] && [ "$env_app_url" != "$APP_URL" ]; then
  echo "WARNING: .env APP_URL is $env_app_url — this run uses $APP_URL" >&2
  echo "         The OAuth callback registered with your provider must match." >&2
fi

# ── start ────────────────────────────────────────────────────────────────────
cleanup() { trap - INT TERM EXIT; kill 0 2>/dev/null || true; }
trap cleanup INT TERM EXIT

{{ngrok http --url="$TUNNEL_DOMAIN" "$APP_PORT"}} &

echo "tunnel: $APP_URL → localhost:$APP_PORT"

# Launch the app WITH the tunnel origin, so links/redirects/webhook
# registrations it emits all point at the reachable host.
APP_URL="$APP_URL" {{your dev command, e.g. pnpm dev}}
