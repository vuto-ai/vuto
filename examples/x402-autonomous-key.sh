#!/usr/bin/env sh
# Accountless API key provisioning via x402 (Base USDC)
# Docs: https://vuto.ai/developers
curl -i -X POST https://vuto.ai/v2/x402/key   -H "Content-Type: application/json"   -d '{}'
