#!/usr/bin/env bash
# Claude Code headersHelper for the gemini-notebook MCP: decrypts the synced ADC
# (GEMINI_NOTEBOOK_ADC_B64 in keys/.env.encrypted), mints a fresh access token, prints {"Authorization": ...}.
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:/home/linuxbrew/.linuxbrew/bin:$PATH"

DOTFILES_PRIVATE="${DOTFILES_PRIVATE:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)/dotfiles-private}"
adc=$(dotenvx get GEMINI_NOTEBOOK_ADC_B64 -f "$DOTFILES_PRIVATE/keys/.env.encrypted" -fk "$DOTFILES_PRIVATE/keys/.env.keys" | base64 -d)

token=$(curl -sf https://oauth2.googleapis.com/token \
    --data-urlencode "client_id=$(jq -r .client_id <<<"$adc")" \
    --data-urlencode "client_secret=$(jq -r .client_secret <<<"$adc")" \
    --data-urlencode "refresh_token=$(jq -r .refresh_token <<<"$adc")" \
    -d grant_type=refresh_token | jq -r .access_token)

jq -cn --arg t "$token" '{Authorization: ("Bearer " + $t)}'
