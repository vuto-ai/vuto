import { createOpenAICompatible } from "@ai-sdk/openai-compatible";
import { generateText } from "ai";

// Vuto 2 OpenAI-compatible provider (524288 context window, 16384 max output tokens)
export const vuto = createOpenAICompatible({
  name: "vuto",
  baseURL: "https://vuto.ai/v2",
  apiKey: process.env.VUTO_API_KEY,
});

export async function runVutoExample(prompt: string): Promise<string> {
  const { text } = await generateText({
    model: vuto("vuto-2"),
    maxOutputTokens: 4096,
    prompt,
  });
  return text;
}
