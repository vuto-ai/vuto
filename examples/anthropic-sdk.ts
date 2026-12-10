// Vuto 2 quickstart with the official Anthropic TypeScript SDK.
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  baseURL: "https://vuto.ai",
  apiKey: process.env.VUTO_API_KEY,
});

const message = await client.messages.create({
  model: "vuto-2",
  max_tokens: 2048,
  messages: [{ role: "user", content: "Explain zero-copy parsing in Rust in 5 bullets." }],
});

console.log(message.content);
