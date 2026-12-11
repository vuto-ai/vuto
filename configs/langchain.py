# Vuto 2 config for LangChain (https://vuto.ai/developers)
import os
from langchain_openai import ChatOpenAI

llm = ChatOpenAI(
    model="vuto-2",
    base_url="https://vuto.ai/v2",
    api_key=os.environ["VUTO_API_KEY"],
)
