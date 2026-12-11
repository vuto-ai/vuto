# Vuto 2 config for CrewAI (https://vuto.ai/developers)
import os
from crewai import LLM

llm = LLM(
    model="openai/vuto-2",
    base_url="https://vuto.ai/v2",
    api_key=os.environ["VUTO_API_KEY"],
)
