import os

# يجب ضبط المتغيرات قبل استيراد التطبيق.
os.environ.setdefault("JWT_SECRET", "test-secret-test-secret-test-secret-123456")
os.environ.setdefault("ENV", "development")
