# GEM Bidder service — Phase 5
# See build plan section 6.4 for full implementation spec.
from fastapi import FastAPI

app = FastAPI(title="ChetnaApps GEM Bidder Service")

@app.get("/api/gem/health")
async def health():
    return {"status": "ok"}
