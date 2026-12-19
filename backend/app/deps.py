import uuid

import jwt
from fastapi import Header, HTTPException, status

from . import db
from .security import decode_access_token


def _unauthorized() -> HTTPException:
    return HTTPException(
        status_code=status.HTTP_401_UNAUTHORIZED,
        detail="يلزم تسجيل الدخول",
        headers={"WWW-Authenticate": "Bearer"},
    )


def _bearer(authorization: str | None) -> str | None:
    if not authorization:
        return None
    scheme, _, token = authorization.partition(" ")
    if scheme.lower() != "bearer" or not token.strip():
        raise _unauthorized()
    return token.strip()


def _load_user(token: str) -> dict:
    try:
        payload = decode_access_token(token)
        user_id = uuid.UUID(payload["sub"])
    except (jwt.InvalidTokenError, ValueError, KeyError):
        raise _unauthorized() from None
    with db.connection() as conn:
        user = conn.execute(
            "SELECT id, email, display_name, role, locale, is_active FROM users WHERE id = %s",
            (user_id,),
        ).fetchone()
    if user is None or not user["is_active"]:
        raise _unauthorized()
    return user


def get_current_user(authorization: str | None = Header(default=None)) -> dict:
    token = _bearer(authorization)
    if token is None:
        raise _unauthorized()
    return _load_user(token)


def get_optional_user(authorization: str | None = Header(default=None)) -> dict | None:
    token = _bearer(authorization)
    if token is None:
        return None
    return _load_user(token)
