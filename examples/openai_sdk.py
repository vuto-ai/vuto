"""Vuto 2 quickstart with the official OpenAI Python SDK."""
import os
from openai import OpenAI

client = OpenAI(
    base_url="https://vuto.ai/v2",
    api_key=os.environ["VUTO_API_KEY"],
)

response = client.chat.completions.create(
    model="vuto-2",
    messages=[{"role": "user", "content": "Write a minimal rate limiter in Python."}],
    reasoning_effort="medium",
    max_completion_tokens=2048,
)
print(response.choices[0].message.content)
