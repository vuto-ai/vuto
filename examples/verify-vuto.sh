#!/usr/bin/env bash
set -euo pipefail

: "${VUTO_API_KEY:?Set VUTO_API_KEY first (https://vuto.ai/developers)}"

echo "1/5 GET /v2/models"
curl -fsS https://vuto.ai/v2/models -H "Authorization: Bearer $VUTO_API_KEY" | head -c 160 && echo ""

echo "2/5 POST /v2/chat/completions"
curl -fsS https://vuto.ai/v2/chat/completions \
  -H "Authorization: Bearer $VUTO_API_KEY" -H "Content-Type: application/json" \
  -d '{"model":"vuto-2","reasoning_effort":"none","max_completion_tokens":16,"messages":[{"role":"user","content":"Reply with OK."}]}' | head -c 220 && echo ""

echo "3/5 POST /v2/responses (OpenAI Responses API)"
curl -fsS https://vuto.ai/v2/responses \
  -H "Authorization: Bearer $VUTO_API_KEY" -H "Content-Type: application/json" \
  -d '{"model":"vuto-2","reasoning":{"effort":"none"},"max_output_tokens":16,"input":"Reply with OK."}' | head -c 220 && echo ""

echo "4/5 POST /v2/messages (Anthropic Messages API)"
curl -fsS https://vuto.ai/v2/messages \
  -H "x-api-key: $VUTO_API_KEY" -H "anthropic-version: 2023-06-01" -H "Content-Type: application/json" \
  -d '{"model":"vuto-2","max_tokens":16,"messages":[{"role":"user","content":"Reply with OK."}]}' | head -c 220 && echo ""

echo "5/5 POST /mcp (Streamable HTTP MCP)"
curl -fsS https://vuto.ai/mcp \
  -H "Authorization: Bearer $VUTO_API_KEY" -H "Content-Type: application/json" -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}' | head -c 220 && echo ""

echo "All 5 Vuto 2 endpoints passed."
