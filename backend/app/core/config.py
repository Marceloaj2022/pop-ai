import os
from pydantic_settings import BaseSettings
from dotenv import load_dotenv

load_dotenv()

class Settings(BaseSettings):
    API_V1_STR: str = "/api/v1"
    PROJECT_NAME: str = "POP AI API"
    
    # SQLite Database config
    DATABASE_URL: str = "sqlite:///./pop_ai.db"
    
    # Gemini API Key
    GEMINI_API_KEY: str = os.getenv("GEMINI_API_KEY", "")
    
    # Dev settings
    ALLOW_ORIGINS: list[str] = ["*"]

settings = Settings()
