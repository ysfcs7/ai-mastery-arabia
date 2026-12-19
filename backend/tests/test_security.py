"""اختبارات وحدة لا تحتاج قاعدة بيانات. تعمل بـ pytest أو:  python -m unittest discover tests"""
import os
import time
import unittest

os.environ.setdefault("JWT_SECRET", "test-secret-test-secret-test-secret-123456")

import jwt  # noqa: E402

from app import security  # noqa: E402
from app.config import get_settings  # noqa: E402


class PasswordTests(unittest.TestCase):
    def test_hash_and_verify(self):
        stored = security.hash_password("كلمة-مرور-قوية-123")
        self.assertTrue(security.verify_password("كلمة-مرور-قوية-123", stored))
        self.assertFalse(security.verify_password("كلمة-مرور-قوية-124", stored))

    def test_hash_is_salted(self):
        a = security.hash_password("same-password-1")
        b = security.hash_password("same-password-1")
        self.assertNotEqual(a, b)

    def test_hash_does_not_contain_password(self):
        self.assertNotIn("same-password-1", security.hash_password("same-password-1"))

    def test_malformed_hash_is_rejected_not_raised(self):
        for bad in ["", "plain", "scrypt$1$2", "bcrypt$a$b$c$d$e", "scrypt$x$8$2$AA==$AA=="]:
            self.assertFalse(security.verify_password("x", bad))

    def test_dummy_path_returns_false(self):
        self.assertFalse(security.verify_password_or_dummy("anything", None))
        stored = security.hash_password("abc-def-ghi-1")
        self.assertTrue(security.verify_password_or_dummy("abc-def-ghi-1", stored))


class TokenTests(unittest.TestCase):
    def test_access_token_roundtrip(self):
        token = security.create_access_token("11111111-1111-1111-1111-111111111111", "student")
        payload = security.decode_access_token(token)
        self.assertEqual(payload["sub"], "11111111-1111-1111-1111-111111111111")
        self.assertEqual(payload["role"], "student")

    def test_tampered_token_rejected(self):
        token = security.create_access_token("u", "student")
        head, body, sig = token.split(".")
        with self.assertRaises(jwt.InvalidTokenError):
            security.decode_access_token(f"{head}.{body}.{sig[:-2]}xx")

    def test_wrong_secret_rejected(self):
        forged = jwt.encode({"sub": "u", "type": "access", "exp": int(time.time()) + 60},
                            "another-secret-another-secret-another-1", algorithm="HS256")
        with self.assertRaises(jwt.InvalidTokenError):
            security.decode_access_token(forged)

    def test_expired_token_rejected(self):
        expired = jwt.encode({"sub": "u", "type": "access", "exp": int(time.time()) - 10},
                             get_settings().jwt_secret, algorithm="HS256")
        with self.assertRaises(jwt.InvalidTokenError):
            security.decode_access_token(expired)

    def test_non_access_type_rejected(self):
        other = jwt.encode({"sub": "u", "type": "refresh", "exp": int(time.time()) + 60},
                           get_settings().jwt_secret, algorithm="HS256")
        with self.assertRaises(jwt.InvalidTokenError):
            security.decode_access_token(other)

    def test_alg_none_rejected(self):
        unsigned = jwt.encode({"sub": "u", "type": "access", "exp": int(time.time()) + 60},
                              key=None, algorithm="none")
        with self.assertRaises(jwt.InvalidTokenError):
            security.decode_access_token(unsigned)

    def test_missing_exp_rejected(self):
        no_exp = jwt.encode({"sub": "u", "type": "access"}, get_settings().jwt_secret, algorithm="HS256")
        with self.assertRaises(jwt.InvalidTokenError):
            security.decode_access_token(no_exp)


class OpaqueTokenTests(unittest.TestCase):
    def test_tokens_unique_and_hash_stable(self):
        a, b = security.new_opaque_token(), security.new_opaque_token()
        self.assertNotEqual(a, b)
        self.assertEqual(security.hash_token(a), security.hash_token(a))
        self.assertNotEqual(security.hash_token(a), a)
        self.assertEqual(len(security.hash_token(a)), 64)


if __name__ == "__main__":
    unittest.main()
