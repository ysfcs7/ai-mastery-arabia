import re
import uuid

from pydantic import BaseModel, EmailStr, Field, field_validator


class RegisterIn(BaseModel):
    email: EmailStr
    password: str = Field(min_length=10, max_length=128)
    display_name: str = Field(min_length=2, max_length=80)

    @field_validator("email")
    @classmethod
    def lowercase_email(cls, v: str) -> str:
        return v.strip().lower()

    @field_validator("display_name")
    @classmethod
    def clean_name(cls, v: str) -> str:
        v = re.sub(r"\s+", " ", v).strip()
        if len(v) < 2:
            raise ValueError("الاسم قصير جداً")
        return v

    @field_validator("password")
    @classmethod
    def password_not_trivial(cls, v: str) -> str:
        if v.isdigit() or len(set(v)) < 4:
            raise ValueError("كلمة المرور ضعيفة جداً")
        return v


class LoginIn(BaseModel):
    email: EmailStr
    password: str = Field(min_length=1, max_length=128)

    @field_validator("email")
    @classmethod
    def lowercase_email(cls, v: str) -> str:
        return v.strip().lower()


class RefreshIn(BaseModel):
    refresh_token: str = Field(min_length=10, max_length=200)


class UserOut(BaseModel):
    id: uuid.UUID
    email: str
    display_name: str
    role: str
    locale: str


class TokensOut(BaseModel):
    access_token: str
    refresh_token: str
    token_type: str = "bearer"
    expires_in: int
    user: UserOut


class AnswerIn(BaseModel):
    question_id: uuid.UUID
    option_id: uuid.UUID


class AttemptIn(BaseModel):
    answers: list[AnswerIn] = Field(min_length=1, max_length=100)


class TutorIn(BaseModel):
    message: str = Field(min_length=1, max_length=2000)
    lesson_id: uuid.UUID | None = None
    conversation_id: uuid.UUID | None = None
