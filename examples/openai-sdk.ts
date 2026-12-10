// Vuto 2 quickstart with the official OpenAI TypeScript SDK.
import OpenAI from "openai";

const client = new OpenAI({
  baseURL: "https://vuto.ai/v2",
  apiKey: process.env.VUTO_API_KEY,
});

const response = await client.chat.completions.create({
  model: "vuto-2",
  messages: [{ role: "user", content: "Write a minimal token bucket in TypeScript." }],
  max_completion_tokens: 2048,
});

console.log(response.choices[0]?.message?.content);
