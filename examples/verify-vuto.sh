#!/usr/bin/env sh
# Verify your VUTO_API_KEY across Models, OpenAI Chat Completions, Anthropic Messages, and MCP.
# Usage: VUTO_API_KEY=vt_... sh examples/verify-vuto.sh
set -eu

if [ -z "${VUTO_API_KEY:-}" ]; then
  echo "Error: export VUTO_API_KEY first (get one at https://vuto.ai/console/keys)." >&2
  exit 1
fi

echo "1/4 Checking GET https://vuto.ai/v2/models ..."
curl -fsS https://vuto.ai/v2/models   -H "Authorization: Bearer ${VUTO_API_KEY}" | grep -q '"vuto-2"'
echo "    OK: vuto-2 listed"

echo "2/4 Checking POST https://vuto.ai/v2/chat/completions ..."
curl -fsS https://vuto.ai/v2/chat/completions   -H "Authorization: Bearer ${VUTO_API_KEY}"   -H "Content-Type: application/json"   -d '{"model":"vuto-2","messages":[{"role":"user","content":"Reply with OK"}],"max_completion_tokens":16,"reasoning_effort":"none"}'   | grep -q '"choices"'
echo "    OK: OpenAI Chat Completions succeeded"

echo "3/4 Checking POST https://vuto.ai/v2/messages (Anthropic Messages API) ..."
curl -fsS https://vuto.ai/v2/messages   -H "x-api-key: ${VUTO_API_KEY}"   -H "anthropic-version: 2023-06-01"   -H "Content-Type: application/json"   -d '{"model":"vuto-2","max_tokens":16,"messages":[{"role":"user","content":"Reply with OK"}],"output_config":{"effort":"none"}}'   | grep -q '"content"'
echo "    OK: Anthropic Messages API succeeded"

echo "4/4 Checking POST https://vuto.ai/mcp (Streamable HTTP MCP) ..."
curl -fsS https://vuto.ai/mcp   -H "Authorization: Bearer ${VUTO_API_KEY}"   -H "Content-Type: application/json"   -H "Accept: application/json, text/event-stream"   -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"vuto_usage","arguments":{}}}'   | grep -q '"usage.summary"'
echo "    OK: MCP tools/call succeeded"

echo "All 4 live Vuto 2 endpoints verified."
