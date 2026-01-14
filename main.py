from fastapi import FastAPI
from datetime import datetime
import socket
import os

app = FastAPI(title="Hello Cloud API")

@app.get("/")
def root():
    return {
        "message": "Hello Cloud 👋",
        "time_utc": datetime.utcnow().isoformat() + "Z"
    }

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/whoami")
def whoami():
    return {
        "hostname": socket.gethostname(),
        "env": {
            "APP_ENV": os.getenv("APP_ENV", "not-set")
        }
    }
