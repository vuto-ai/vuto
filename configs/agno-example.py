"""Run an Agno agent backed by Vuto 2 (https://vuto.ai/developers)."""
import os
from agno.agent import Agent
from agno.models.openai.like import OpenAILike

agent = Agent(
    model=OpenAILike(
        id="vuto-2",
        name="Vuto",
        provider="Vuto",
        base_url="https://vuto.ai/v2",
        api_key=os.environ["VUTO_API_KEY"],
    ),
    markdown=True,
)

agent.print_response("Summarize how HTTP 402 x402 agent payments work in 3 bullets.")
