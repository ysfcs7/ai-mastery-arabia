from fastapi import APIRouter, Depends, HTTPException, status

from .. import db
from ..deps import get_current_user

router = APIRouter(tags=["certificates"])

DISCLAIMER_AR = "شهادة إتمام (Completion Certificate) صادرة عن المنصة، وليست شهادة معتمدة أكاديمياً."


@router.get("/certificates")
def my_certificates(user: dict = Depends(get_current_user)):
    with db.connection() as conn:
        return conn.execute(
            "SELECT ce.verification_code, ce.issued_at, c.slug, c.title_ar, c.title_en "
            "FROM certificates ce JOIN courses c ON c.id = ce.course_id WHERE ce.user_id = %s "
            "ORDER BY ce.issued_at DESC", (user["id"],)).fetchall()


@router.get("/certificates/verify/{code}")
def verify_certificate(code: str):
    """عام: يتيح لأي جهة التحقق من شهادة. يعرض الاسم المعروض فقط (لا بريد ولا معرّفات)."""
    with db.connection() as conn:
        row = conn.execute(
            "SELECT ce.verification_code, ce.issued_at, u.display_name, c.title_ar, c.title_en "
            "FROM certificates ce JOIN users u ON u.id = ce.user_id JOIN courses c ON c.id = ce.course_id "
            "WHERE ce.verification_code = %s", (code.strip().upper(),)).fetchone()
    if row is None:
        raise HTTPException(status.HTTP_404_NOT_FOUND, "رمز التحقق غير صحيح")
    return {"valid": True, "disclaimer": DISCLAIMER_AR, **row}
