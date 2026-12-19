import uuid
from datetime import datetime, timedelta, timezone

import psycopg.errors
from fastapi import APIRouter, Depends, HTTPException, Request, Response, status

from .. import db
from ..config import get_settings
from ..deps import get_current_user
from ..schemas import LoginIn, RefreshIn, RegisterIn, TokensOut, UserOut
from ..security import (create_access_token, hash_password, hash_token, new_opaque_token,
                        verify_password_or_dummy)

router = APIRouter(prefix="/auth", tags=["auth"])

MAX_FAILED_LOGINS = 5
LOCK_WINDOW_MINUTES = 15


def _client_ip(request: Request) -> str | None:
    return request.client.host if request.client else None


def _audit(conn, action: str, user_id=None, subject: str | None = None, ip: str | None = None) -> None:
    conn.execute("INSERT INTO audit_logs (user_id, action, subject, ip) VALUES (%s, %s, %s, %s)",
                 (user_id, action, subject, ip))


def _issue_tokens(conn, user: dict) -> dict:
    s = get_settings()
    refresh = new_opaque_token()
    conn.execute(
        "INSERT INTO auth_tokens (user_id, purpose, token_hash, expires_at) VALUES (%s, 'refresh', %s, %s)",
        (user["id"], hash_token(refresh),
         datetime.now(timezone.utc) + timedelta(days=s.refresh_token_days)),
    )
    return {
        "access_token": create_access_token(str(user["id"]), user["role"]),
        "refresh_token": refresh,
        "token_type": "bearer",
        "expires_in": s.access_token_minutes * 60,
        "user": {k: user[k] for k in ("id", "email", "display_name", "role", "locale")},
    }


@router.post("/register", response_model=TokensOut, status_code=status.HTTP_201_CREATED)
def register(body: RegisterIn, request: Request):
    password_hash = hash_password(body.password)
    with db.connection() as conn:
        try:
            user = conn.execute(
                "INSERT INTO users (email, password_hash, display_name) VALUES (%s, %s, %s) "
                "RETURNING id, email, display_name, role, locale",
                (body.email, password_hash, body.display_name),
            ).fetchone()
        except psycopg.errors.UniqueViolation:
            raise HTTPException(status.HTTP_409_CONFLICT, "هذا البريد الإلكتروني مسجل مسبقاً") from None
        _audit(conn, "register", user["id"], body.email, _client_ip(request))
        return _issue_tokens(conn, user)


@router.post("/login", response_model=TokensOut)
def login(body: LoginIn, request: Request):
    ip = _client_ip(request)
    # نتحقق من القفل المؤقت ونقرأ المستخدم في اتصال واحد، ثم نسجّل النتيجة.
    with db.connection() as conn:
        failed = conn.execute(
            "SELECT count(*) AS n FROM audit_logs WHERE action = 'login_failed' AND subject = %s "
            "AND created_at > now() - make_interval(mins => %s::int)",
            (body.email, LOCK_WINDOW_MINUTES),
        ).fetchone()["n"]
        if failed >= MAX_FAILED_LOGINS:
            raise HTTPException(status.HTTP_429_TOO_MANY_REQUESTS,
                                "محاولات كثيرة فاشلة. حاول مرة أخرى بعد بضع دقائق")
        user = conn.execute(
            "SELECT id, email, display_name, role, locale, password_hash, is_active "
            "FROM users WHERE email = %s", (body.email,),
        ).fetchone()

    valid = verify_password_or_dummy(body.password, user["password_hash"] if user else None)

    with db.connection() as conn:
        if not (valid and user and user["is_active"]):
            _audit(conn, "login_failed", user["id"] if user else None, body.email, ip)
            conn.commit()
            raise HTTPException(status.HTTP_401_UNAUTHORIZED, "البريد الإلكتروني أو كلمة المرور غير صحيحة")
        _audit(conn, "login", user["id"], body.email, ip)
        return _issue_tokens(conn, user)


@router.post("/refresh", response_model=TokensOut)
def refresh(body: RefreshIn):
    token_hash = hash_token(body.refresh_token)
    with db.connection() as conn:
        row = conn.execute(
            "SELECT t.id, t.user_id, t.used_at, t.expires_at, u.id AS uid, u.email, u.display_name, "
            "u.role, u.locale, u.is_active FROM auth_tokens t JOIN users u ON u.id = t.user_id "
            "WHERE t.token_hash = %s AND t.purpose = 'refresh'",
            (token_hash,),
        ).fetchone()
        invalid = HTTPException(status.HTTP_401_UNAUTHORIZED, "جلسة غير صالحة، سجّل الدخول من جديد")
        if row is None:
            raise invalid
        if row["used_at"] is not None:
            # إعادة استخدام رمز مُستهلَك = احتمال سرقة. نلغي كل جلسات المستخدم.
            conn.execute("UPDATE auth_tokens SET used_at = now() WHERE user_id = %s AND purpose = 'refresh' "
                         "AND used_at IS NULL", (row["user_id"],))
            _audit(conn, "refresh_reuse_detected", row["user_id"])
            conn.commit()
            raise invalid
        if row["expires_at"] <= datetime.now(timezone.utc) or not row["is_active"]:
            raise invalid
        conn.execute("UPDATE auth_tokens SET used_at = now() WHERE id = %s", (row["id"],))
        user = {"id": row["uid"], "email": row["email"], "display_name": row["display_name"],
                "role": row["role"], "locale": row["locale"]}
        return _issue_tokens(conn, user)


@router.post("/logout", status_code=status.HTTP_204_NO_CONTENT)
def logout(body: RefreshIn):
    with db.connection() as conn:
        conn.execute("UPDATE auth_tokens SET used_at = now() WHERE token_hash = %s AND purpose = 'refresh' "
                     "AND used_at IS NULL", (hash_token(body.refresh_token),))
    return Response(status_code=status.HTTP_204_NO_CONTENT)


@router.get("/me", response_model=UserOut)
def me(user: dict = Depends(get_current_user)):
    return {k: user[k] for k in ("id", "email", "display_name", "role", "locale")}
