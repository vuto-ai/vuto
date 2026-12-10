import OpenAI from "openai";

const client = new OpenAI({
  baseURL: "https://vuto.ai/v2",
  apiKey: process.env.VUTO_API_KEY,
});

async function main() {
  const response = await client.responses.create({
    model: "vuto-2",
    instructions: "Be concise.",
    input: "Summarize why stateless OpenAI Responses API helps coding agents.",
    reasoning: { effort: "none" },
    max_output_tokens: 128,
  });

  console.log(response.output_text);
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
