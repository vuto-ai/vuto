#!/usr/bin/env sh
# Vuto 2 with Claude Code (Anthropic Messages API)
# Docs: https://vuto.ai/developers
export ANTHROPIC_BASE_URL="https://vuto.ai"
export ANTHROPIC_API_KEY="${VUTO_API_KEY}"
export ANTHROPIC_MODEL="vuto-2"
exec claude "$@"
