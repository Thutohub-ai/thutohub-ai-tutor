import traceback
import requests

from fastapi import FastAPI, HTTPException
from pydantic import BaseModel

from google.auth import default
from google.auth.transport.requests import Request


# ===============================
# CONFIG
# ===============================

PROJECT_ID = "thutohub-live-tutor"
LOCATION = "us-central1"
MODEL = "gemini-2.0-flash"

API_URL = f"https://{LOCATION}-aiplatform.googleapis.com/v1/projects/{PROJECT_ID}/locations/{LOCATION}/publishers/google/models/{MODEL}:generateContent"


# ===============================
# AUTH
# ===============================

credentials, _ = default()


# ===============================
# FASTAPI
# ===============================

app = FastAPI(title="ThutoHub AI Tutor Backend")


class GenerateRequest(BaseModel):
    prompt: str


# ===============================
# HEALTH
# ===============================

@app.get("/health")
def health():
    return {"status": "ok"}


# ===============================
# GENERATE
# ===============================

@app.post("/generate")
async def generate(request: GenerateRequest):

    try:

        prompt = request.prompt.strip()

        if not prompt:
            raise HTTPException(
                status_code=400,
                detail="Prompt cannot be empty"
            )

        # Refresh auth token
        credentials.refresh(Request())

        headers = {
            "Authorization": f"Bearer {credentials.token}",
            "Content-Type": "application/json"
        }

        payload = {
            "contents": [
                {
                    "role": "user",
                    "parts": [
                        {"text": prompt}
                    ]
                }
            ],
            "generationConfig": {
                "temperature": 0.4,
                "maxOutputTokens": 512
            }
        }

        response = requests.post(
            API_URL,
            headers=headers,
            json=payload,
            timeout=30
        )

        data = response.json()

        print("VERTEX RESPONSE:", data)

        candidates = data.get("candidates")

        if not candidates:
            raise HTTPException(
                status_code=500,
                detail=f"No candidates returned: {data}"
            )

        text = candidates[0]["content"]["parts"][0]["text"]

        return {
            "success": True,
            "response": text
        }

    except Exception as e:

        print("\n===== ERROR =====")
        traceback.print_exc()
        print("=================\n")

        raise HTTPException(
            status_code=500,
            detail=str(e)
        )