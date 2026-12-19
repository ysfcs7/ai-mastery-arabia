"""إعدادات التطبيق من متغيرات البيئة. لا أسرار داخل الكود."""
import os
from dataclasses import dataclass
from functools import lru_cache


@dataclass(frozen=True)
class Settings:
    env: str
    database_url: str
    jwt_secret: str
    access_token_minutes: int
    refresh_token_days: int
    cors_origins: list[str]
    anthropic_api_key: str | None
    tutor_model: str | None
    tutor_daily_limit: int

    @property
    def is_production(self) -> bool:
        return self.env == "production"

    @property
    def tutor_enabled(self) -> bool:
        return bool(self.anthropic_api_key and self.tutor_model)


def _int(name: str, default: int) -> int:
    raw = os.environ.get(name)
    if raw is None or raw == "":
        return default
    try:
        return int(raw)
    except ValueError:
        raise RuntimeError(f"المتغير {name} يجب أن يكون رقماً") from None


@lru_cache
def get_settings() -> Settings:
    secret = os.environ.get("JWT_SECRET", "")
    if len(secret) < 32:
        raise RuntimeError("JWT_SECRET مطلوب ويجب ألا يقل عن 32 حرفاً "
                           "(مثال للتوليد: python -c \"import secrets; print(secrets.token_urlsafe(48))\")")
    origins = [o.strip() for o in os.environ.get("CORS_ORIGINS", "").split(",") if o.strip()]
    return Settings(
        env=os.environ.get("ENV", "development"),
        database_url=os.environ.get("DATABASE_URL", ""),
        jwt_secret=secret,
        access_token_minutes=_int("ACCESS_TOKEN_MINUTES", 15),
        refresh_token_days=_int("REFRESH_TOKEN_DAYS", 30),
        cors_origins=origins,
        anthropic_api_key=os.environ.get("ANTHROPIC_API_KEY") or None,
        tutor_model=os.environ.get("TUTOR_MODEL") or None,
        tutor_daily_limit=_int("TUTOR_DAILY_LIMIT", 30),
    )
