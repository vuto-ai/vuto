# Vuto 2 config for LlamaIndex (https://vuto.ai/developers)
import os
from llama_index.llms.openai_like import OpenAILike

llm = OpenAILike(
    model="vuto-2",
    api_base="https://vuto.ai/v2",
    api_key=os.environ["VUTO_API_KEY"],
    context_window=524288,
    max_tokens=16384,
    is_chat_model=True,
    is_function_calling_model=True,
)
