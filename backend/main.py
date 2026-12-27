from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
import httpx
app = FastAPI(title="AegisAI Guardian Eye")
app.add_middleware(CORSMiddleware, allow_origins=["*"], allow_methods=["*"], allow_headers=["*"])
OLLAMA_URL = "http://127.0.0.1:11434/api/chat"
MODEL = "qwen2.5:3b"
class ChatIn(BaseModel):
    message: str
@app.get("/health")
def health():
    return {"status": "healthy"}
@app.post("/chat")
async def chat(data: ChatIn):
    try:
        async with httpx.AsyncClient(timeout=180) as client:
            r = await client.post(OLLAMA_URL, json={"model": MODEL, "stream": False, "messages": [{"role": "system", "content": "You are AegisAI Guardian Eye: help daily life, empower by knowledge, hidden safeguard. Be kind, clear, practical."}, {"role": "user", "content": data.message}]})
            r.raise_for_status()
            reply = r.json().get("message", {}).get("content", "")
            return {"assistant": "Aegis AI", "model": MODEL, "reply": reply}
    except httpx.TimeoutException:
        raise HTTPException(status_code=504, detail="Ollama timeout")
    except Exception:
        raise HTTPException(status_code=503, detail="Ollama is not running")
