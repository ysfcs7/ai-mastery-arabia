from fastapi import APIRouter, Query

from .. import db

router = APIRouter(tags=["glossary"])


def _like(value: str) -> str:
    escaped = value.replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_")
    return f"%{escaped}%"


@router.get("/glossary")
def search_glossary(q: str | None = Query(default=None, max_length=100),
                    category: str | None = Query(default=None, max_length=50),
                    limit: int = Query(default=50, ge=1, le=200),
                    offset: int = Query(default=0, ge=0)):
    where, params = [], []
    if q and q.strip():
        pattern = _like(q.strip())
        where.append("(term_en ILIKE %s ESCAPE '\\' OR term_ar ILIKE %s ESCAPE '\\' OR definition_ar ILIKE %s ESCAPE '\\')")
        params += [pattern, pattern, pattern]
    if category:
        where.append("category = %s")
        params.append(category)
    clause = ("WHERE " + " AND ".join(where)) if where else ""
    with db.connection() as conn:
        total = conn.execute(f"SELECT count(*) AS n FROM glossary_terms {clause}", params).fetchone()["n"]
        items = conn.execute(
            f"SELECT term_en, term_ar, category, definition_ar FROM glossary_terms {clause} "
            "ORDER BY lower(term_en) LIMIT %s OFFSET %s", params + [limit, offset]).fetchall()
    return {"total": total, "items": items}


@router.get("/prompts")
def list_prompts(category: str | None = Query(default=None, max_length=50)):
    with db.connection() as conn:
        if category:
            return conn.execute("SELECT slug, category, title_ar, title_en, template FROM prompt_templates "
                                "WHERE category = %s ORDER BY slug", (category,)).fetchall()
        return conn.execute("SELECT slug, category, title_ar, title_en, template FROM prompt_templates "
                            "ORDER BY category, slug").fetchall()
