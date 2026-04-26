from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    db_url: str
    jwt_secret: str
    anthropic_api_key: str = ""
    attendance_url: str = "http://attendance:8001"

    class Config:
        env_file = ".env"


settings = Settings()
