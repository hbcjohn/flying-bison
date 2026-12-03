#!/usr/bin/env bash
# Deploy the Flying Bison site to Cloudflare Pages.
#
#   ./deploy.sh              # production (project's production branch is `main`)
#   ./deploy.sh --branch foo # preview deployment
#
# Why a staged copy: `wrangler pages deploy .` publishes every file in the directory,
# including dev-only ones (HANDOFF.md, *.v2.html drafts, package.json). Pages does NOT
# honour `.assetsignore` or `.gitignore` for this uploader, so the exclusion has to
# happen before wrangler sees the directory.
#
# Credentials: ~/.openclaw/workspace/.credentials/cloudflare.json
#   fields `cloudflare_global_api_key` and `email`, exported as the env vars
#   CLOUDFLARE_API_KEY / CLOUDFLARE_EMAIL that wrangler expects.

set -euo pipefail
cd "$(dirname "$0")"

PROJECT="flying-bison"
CREDS="${CLOUDFLARE_CREDS:-$HOME/.openclaw/workspace/.credentials/cloudflare.json}"

# Prefer a scoped API token when the environment provides one (the bot's profile exports
# CLOUDFLARE_API_TOKEN + CLOUDFLARE_ACCOUNT_ID). Fall back to the account global key so an
# operator can still deploy by hand from a shell that has only the creds file.
if [[ -z "${CLOUDFLARE_API_TOKEN:-}" ]]; then
  if [[ -z "${CLOUDFLARE_API_KEY:-}" || -z "${CLOUDFLARE_EMAIL:-}" ]]; then
    if [[ ! -f "$CREDS" ]]; then
      echo "error: no CLOUDFLARE_API_TOKEN, no CLOUDFLARE_API_KEY/CLOUDFLARE_EMAIL, and no creds file at $CREDS" >&2
      exit 1
    fi
    eval "$(python3 - "$CREDS" <<'PY'
import json, sys, shlex
d = json.load(open(sys.argv[1]))
print("export CLOUDFLARE_API_KEY=%s" % shlex.quote(d["cloudflare_global_api_key"]))
print("export CLOUDFLARE_EMAIL=%s" % shlex.quote(d["email"]))
PY
)"
  fi
fi

STAGE="$(mktemp -d "${TMPDIR:-/tmp}/fb-deploy.XXXXXX")"
trap 'rm -rf "$STAGE"' EXIT

rsync -a \
  --exclude '.git' \
  --exclude '.wrangler' \
  --exclude '.assetsignore' \
  --exclude 'deploy.sh' \
  --exclude 'HANDOFF.md' \
  --exclude '*.v2.html' \
  --exclude 'package.json' \
  --exclude 'package-lock.json' \
  --exclude 'handoff-shots' \
  ./ "$STAGE"/

echo "publishing $(find "$STAGE" -type f | wc -l) files"
npx --yes wrangler pages deploy "$STAGE" --project-name="$PROJECT" --commit-dirty=true "$@"
