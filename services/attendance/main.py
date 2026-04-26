# Attendance service — Phase 2
# See build plan section 6.1 for full implementation spec.
from fastapi import FastAPI

app = FastAPI(title="ChetnaApps Attendance Service")

@app.get("/api/attendance/health")
async def health():
    return {"status": "ok"}
