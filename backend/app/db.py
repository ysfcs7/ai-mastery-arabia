"""اتصال PostgreSQL عبر مجمّع اتصالات. الاستعلامات SQL صريحة على database/schema.sql."""
from psycopg.rows import dict_row
from psycopg_pool import ConnectionPool

from .config import get_settings

_pool: ConnectionPool | None = None


def open_pool() -> None:
    global _pool
    url = get_settings().database_url
    if not url:
        raise RuntimeError("DATABASE_URL غير مضبوط")
    _pool = ConnectionPool(
        conninfo=url,
        min_size=1,
        max_size=10,
        kwargs={"row_factory": dict_row},
        timeout=10,
        open=True,
    )
    _pool.wait(timeout=15)


def close_pool() -> None:
    global _pool
    if _pool is not None:
        _pool.close()
        _pool = None


def connection():
    """استخدمه هكذا:  with connection() as conn: ...
    يُنفَّذ commit عند الخروج بسلام، و rollback عند أي استثناء (بما فيه HTTPException)."""
    if _pool is None:
        raise RuntimeError("مجمّع الاتصالات غير مفتوح")
    return _pool.connection()
