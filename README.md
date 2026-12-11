# Vuto 2 Developer Quickstart & Agent Configs

Official starter repository for **Vuto 2** (`vuto-2`) by Vuto, Inc.

- Website: https://vuto.ai
- API Keys Console: https://vuto.ai/console/keys
- Developer docs: https://vuto.ai/developers
- Pricing: https://vuto.ai/pricing
- Comparisons: [Compare Hub](https://vuto.ai/compare) ([vs OpenAI](https://vuto.ai/compare/openai), [vs Claude](https://vuto.ai/compare/claude), [vs OpenRouter](https://vuto.ai/compare/openrouter), [vs Together AI](https://vuto.ai/compare/together), [vs Fireworks AI](https://vuto.ai/compare/fireworks), [vs Groq](https://vuto.ai/compare/groq), [vs Venice AI](https://vuto.ai/compare/venice))
- Machine-readable reference: https://vuto.ai/llms.txt
- OpenAPI 3.1.0 spec: https://vuto.ai/.well-known/openapi.json
- Official MCP Registry: `ai.vuto/vuto` (`https://vuto.ai/mcp`)

## Model Specifications (`vuto-2`)

| Spec | Value |
| --- | --- |
| Context window | `524,288` tokens |
| Max output | `16,384` tokens |
| Input pricing | `$1.00 / 1M` tokens |
| Cached input pricing | `$0.03 / 1M` tokens |
| Output pricing | `$4.00 / 1M` tokens |
| Modalities | Text, images (`jpeg`, `png`, `gif`, `webp`), PDF & office documents |
| Reasoning control | `reasoning_effort`: `none`, `low`, `medium`, `high`, `max` |
| APIs | OpenAI Chat Completions (`/v2/chat/completions`), OpenAI Responses (`/v2/responses`, `/v1/responses`), Anthropic Messages (`/v2/messages`, `/v1/messages`), Images (`/v2/images/generations`, `/v2/images/edits`), Web Search (`/v2/web/search`), MCP (`/mcp`) |
| Billing | Prepaid credits & Pro/Max/Ultra plans via Apple Pay (1-tap $5 top-up at https://vuto.ai/console/billing?buy=credits-5&pay=apple), Card, Monero (`XMR`), USDC, BTC, ETH, SOL. No 5-hour rate caps. |

## 1. One-Command CLI Setup

Install the Vuto CLI and wire every detected editor or agent automatically:

```sh
curl -fsSL https://vuto.ai/install | sh
vuto login
vuto connect --auto
```

Homebrew (macOS Apple Silicon & Linux):

```sh
brew tap vuto-ai/vuto https://github.com/vuto-ai/vuto
brew install vuto-ai/vuto/vuto
```

Windows PowerShell:

```powershell
irm https://vuto.ai/install.ps1 | iex
```

Supported `vuto connect` targets include Cursor, Windsurf, VS Code, Zed, Cline, Roo Code, Claude Code, and OpenCode.

## 2. Coding Agent Configurations (`configs/`)

| Tool | Config File | Endpoint |
| --- | --- | --- |
| Claude Code | [`configs/claude-code.sh`](configs/claude-code.sh) | `ANTHROPIC_BASE_URL=https://vuto.ai` |
| Codex CLI | [`configs/codex-config.toml`](configs/codex-config.toml) | `https://vuto.ai/v2` (`wire_api = "responses"`) |
| OpenCode | [`configs/opencode.json`](configs/opencode.json) | `https://vuto.ai/v2` + local MCP |
| Cline / Roo Code / Kilo Code | [`configs/cline-roo-kilo.json`](configs/cline-roo-kilo.json) | `https://vuto.ai/v2` |
| Cursor (MCP) | [`configs/cursor-mcp.json`](configs/cursor-mcp.json) | Local `vuto mcp` |
| VS Code (MCP) | [`configs/vscode-mcp.json`](configs/vscode-mcp.json) | Local `vuto mcp` |
| Remote Streamable HTTP MCP | [`configs/mcp-remote.json`](configs/mcp-remote.json) ([Guide](https://vuto.ai/guides/mcp)) | `https://vuto.ai/mcp` |
| Zed | [`configs/zed-settings.json`](configs/zed-settings.json) | `https://vuto.ai/v2` |
| Aider | [`configs/aider.env`](configs/aider.env) | `https://vuto.ai/v2` |
| LiteLLM Proxy | [`configs/litellm-config.yaml`](configs/litellm-config.yaml) | `https://vuto.ai/v2` |
| OpenClaw | [`configs/openclaw.json`](configs/openclaw.json) | `https://vuto.ai/v2` |
| Vercel AI SDK | [`configs/vercel-ai-sdk.ts`](configs/vercel-ai-sdk.ts) | `@ai-sdk/openai-compatible` |
| SillyTavern (1-Click Extension) | [vuto-ai/vuto-sillytavern](https://github.com/vuto-ai/vuto-sillytavern) | `https://vuto.ai/v2` |
| Continue | [`configs/continue-config.yaml`](configs/continue-config.yaml) | `https://vuto.ai/v2` |
| Agno | [`configs/agno-example.py`](configs/agno-example.py) | `https://vuto.ai/v2` |
| CrewAI | [`configs/crewai.py`](configs/crewai.py) ([Guide](https://vuto.ai/guides/crewai)) | `https://vuto.ai/v2` |
| LlamaIndex | [`configs/llamaindex.py`](configs/llamaindex.py) ([Guide](https://vuto.ai/guides/llamaindex)) | `https://vuto.ai/v2` |
| LangChain | [`configs/langchain.py`](configs/langchain.py) ([Guide](https://vuto.ai/guides/langchain)) | `https://vuto.ai/v2` |
| Promptfoo | [`configs/promptfooconfig.yaml`](configs/promptfooconfig.yaml) | `https://vuto.ai/v2` |
| OpenHands | [`configs/openhands.env`](configs/openhands.env) ([Guide](https://vuto.ai/guides/openhands)) | `https://vuto.ai/v2` |
| goose | [`configs/goose.env`](configs/goose.env) ([Guide](https://vuto.ai/guides/goose)) | `https://vuto.ai/v2` |
| Bolt.diy | [`configs/bolt-diy.env`](configs/bolt-diy.env) | `https://vuto.ai/v2` |
| Crush (Catwalk) | [`configs/crush-catwalk.json`](configs/crush-catwalk.json) ([Guide](https://vuto.ai/guides/crush)) | `https://vuto.ai/v2` |
| AIChat CLI | [`configs/aichat.yaml`](configs/aichat.yaml) ([Guide](https://vuto.ai/guides/aichat)) | `https://vuto.ai/v2` |
| Simon Willison's `llm` CLI | [vuto-ai/llm-vuto](https://github.com/vuto-ai/llm-vuto) | `https://vuto.ai/v2` |
| GPT Researcher | OpenAI-compatible `openai:vuto-2` ([Guide](https://vuto.ai/guides/gpt-researcher)) | `https://vuto.ai/v2` |
| avante.nvim (Neovim) | [`configs/avante.lua`](configs/avante.lua) | `https://vuto.ai/v2` |
| x402 Autonomous Agent (Base USDC) | [`configs/x402-quickstart.sh`](configs/x402-quickstart.sh) ([Guide](https://vuto.ai/guides/x402)) | `POST https://vuto.ai/v2/x402/key` |

### Desktop & Self-Hosted AI Apps

| App | Config / Setup | Base URL |
| --- | --- | --- |
| Open WebUI | [`configs/open-webui.env`](configs/open-webui.env) ([Guide](https://vuto.ai/guides/open-webui)) | `https://vuto.ai/v2` |
| LobeHub / LobeChat | [`configs/lobehub.env`](configs/lobehub.env) | `https://vuto.ai/v2` |
| LibreChat | [`configs/librechat.yaml`](configs/librechat.yaml) ([Guide](https://vuto.ai/guides/open-webui)) | `https://vuto.ai/v2` |
| AnythingLLM | [`configs/anythingllm.env`](configs/anythingllm.env) | `https://vuto.ai/v2` |
| SillyTavern | [vuto-ai/vuto-sillytavern](https://github.com/vuto-ai/vuto-sillytavern) ([Guide](https://vuto.ai/guides/sillytavern)) | `https://vuto.ai/v2` |
| Chatbox | [`configs/chatbox.json`](configs/chatbox.json) ([Guide](https://vuto.ai/guides/chatbox)) | `https://vuto.ai/v2` |
| Cherry Studio | Add OpenAI-compatible provider `vuto-2` ([Guide](https://vuto.ai/guides/cherry-studio)) | `https://vuto.ai/v2` |
| NextChat | [`configs/nextchat.env`](configs/nextchat.env) ([Guide](https://vuto.ai/guides/nextchat)) | `https://vuto.ai/v2` |
| Dify | OpenAI-compatible provider `vuto-2` ([Guide](https://vuto.ai/guides/dify)) | `https://vuto.ai/v2` |
| Bolt.diy | [`configs/bolt-diy.env`](configs/bolt-diy.env) ([Guide](https://vuto.ai/guides/bolt)) | `https://vuto.ai/v2` |
| Fabric CLI | [`configs/fabric.env`](configs/fabric.env) ([Guide](https://vuto.ai/guides/fabric)) | `https://vuto.ai/v2` |
| RAGFlow | [`configs/ragflow.json`](configs/ragflow.json) ([Guide](https://vuto.ai/guides/ragflow)) | `https://vuto.ai/v2` |
| MaxKB | OpenAI-compatible provider `vuto-2` ([Guide](https://vuto.ai/guides/maxkb)) | `https://vuto.ai/v2` |

## 3. SDK & Autonomous Agent Examples (`examples/`)

- **OpenAI Python SDK**: [`examples/openai_sdk.py`](examples/openai_sdk.py)
- **OpenAI TypeScript SDK**: [`examples/openai-sdk.ts`](examples/openai-sdk.ts)
- **Anthropic TypeScript SDK**: [`examples/anthropic-sdk.ts`](examples/anthropic-sdk.ts)
- **Accountless x402 Base USDC API Key**: [`examples/x402-autonomous-key.sh`](examples/x402-autonomous-key.sh)
- **1-Command Live Verification Script** (Models, Chat, Anthropic Messages, MCP): [`examples/verify-vuto.sh`](examples/verify-vuto.sh)

## 4. MCP Tools (`https://vuto.ai/mcp`)

[![Vuto MCP connector](https://glama.ai/mcp/connectors/ai.vuto/vuto/badges/score.svg)](https://glama.ai/mcp/connectors/ai.vuto/vuto)

Browse all 13 tools and test Vuto online in [Glama MCP Inspector](https://glama.ai/mcp/connectors/ai.vuto/vuto).

Vuto exposes 13 tools over Streamable HTTP (`ai.vuto/vuto` in the Official MCP Registry):
`vuto_chat`, `vuto_usage`, `vuto_find_code`, `vuto_docs_search`, `vuto_cloudflare_docs`, `vuto_site_search`, `vuto_generate_image`, `vuto_edit_image`, `vuto_discover_tools`, `vuto_run_tool`, `vuto_execute_code`, `vuto_decide`, and `vuto_people_search`.

## License

MIT

## Installable MCP Server (`vuto-mcp`) & Glama Listing

Run Vuto's 13 hosted MCP tools (`vuto_chat`, `vuto_usage`, `vuto_find_code`, `vuto_docs_search`, `vuto_cloudflare_docs`, `vuto_site_search`, `vuto_generate_image`, `vuto_edit_image`, `vuto_discover_tools`, `vuto_run_tool`, `vuto_execute_code`, `vuto_decide`, `vuto_people_search`) over stdio in Claude Desktop, Cursor, Windsurf, or any local MCP client with zero external dependencies:

```bash
npx -y github:vuto-ai/vuto
```

```json
{
  "mcpServers": {
    "vuto": {
      "command": "npx",
      "args": ["-y", "github:vuto-ai/vuto"],
      "env": {
        "VUTO_API_KEY": "paste_your_vuto_key"
      }
    }
  }
}
```

### Inspect on Glama before installing

[![vuto-ai/vuto MCP server](https://glama.ai/mcp/servers/vuto-ai/vuto/badges/score.svg)](https://glama.ai/mcp/servers/vuto-ai/vuto)

View Vuto's verified listings on [Glama MCP Servers (`vuto-ai/vuto`)](https://glama.ai/mcp/servers/vuto-ai/vuto) and [Glama Remote Connectors (`ai.vuto/vuto`)](https://glama.ai/mcp/connectors/ai.vuto/vuto) to:

- Browse all 13 MCP tools, schemas, and the live quality score.
- Test the server directly in the browser with [Glama MCP Inspector](https://glama.ai/mcp/inspector) before installing.

### Wave 6 Ecosystem Configs & Comparisons

- Starter configs: [`configs/fastgpt.json`](configs/fastgpt.json), [`configs/lobehub.json`](configs/lobehub.json), [`configs/librechat.yaml`](configs/librechat.yaml), [`configs/khoj.env`](configs/khoj.env), [`configs/continue-config.yaml`](configs/continue-config.yaml), [`configs/roo-code.json`](configs/roo-code.json)
- Setup guides: [FastGPT](https://vuto.ai/guides/fastgpt) · [LobeHub](https://vuto.ai/guides/lobehub) · [LibreChat](https://vuto.ai/guides/librechat) · [Khoj](https://vuto.ai/guides/khoj) · [Continue](https://vuto.ai/guides/continue) · [Roo Code & Kilo Code](https://vuto.ai/guides/roo-code)
- Cost comparisons & interactive estimator: [Compare Hub](https://vuto.ai/compare) · [vs xAI Grok](https://vuto.ai/compare/xai) · [vs Mistral](https://vuto.ai/compare/mistral) · [vs Gemini](https://vuto.ai/compare/gemini) · [vs Perplexity](https://vuto.ai/compare/perplexity)
