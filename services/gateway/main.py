from fastapi import FastAPI, HTTPException, Depends, status
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
import databases
from auth import verify_password, create_token, get_current_user
from config import settings

app = FastAPI(title="ChetnaApps Gateway")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

database = databases.Database(settings.db_url)


@app.on_event("startup")
async def startup():
    await database.connect()


@app.on_event("shutdown")
async def shutdown():
    await database.disconnect()


class LoginRequest(BaseModel):
    username: str
    password: str


@app.post("/api/auth/login")
async def login(req: LoginRequest):
    row = await database.fetch_one(
        "SELECT id, username, password_hash, role FROM users WHERE username = :u",
        {"u": req.username},
    )
    if not row or not verify_password(req.password, row["password_hash"]):
        raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED, detail="Invalid credentials")

    token = create_token({"sub": str(row["id"]), "username": row["username"], "role": row["role"]})
    return {"access_token": token, "token_type": "bearer", "username": row["username"], "role": row["role"]}


@app.get("/api/auth/me")
async def me(current_user: dict = Depends(get_current_user)):
    return {"username": current_user["username"], "role": current_user["role"]}


@app.get("/api/auth/health")
async def health():
    return {"status": "ok"}
