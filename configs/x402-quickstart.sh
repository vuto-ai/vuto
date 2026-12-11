#!/usr/bin/env sh
# Accountless Base USDC API key provisioning via x402 v2 (no signup, no KYC).
# Step 1: Request the x402 challenge (returns HTTP 402 + PAYMENT-REQUIRED header on Base eip155:8453).
# Step 2: Sign the $5.00 USDC authorization with your x402 client and retry with PAYMENT-SIGNATURE.
# Docs: https://vuto.ai/developers | https://vuto.ai/llms.txt
set -eu

curl -i -sS -X POST https://vuto.ai/v2/x402/key \
  -H "Content-Type: application/json" \
  -d '{}'
