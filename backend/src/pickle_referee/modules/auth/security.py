"""Standard-library scrypt and opaque random secrets; never log their values."""

import hashlib
import hmac
import secrets


def secret() -> str:
    return secrets.token_urlsafe(32)


def digest(value: str) -> str:
    return hashlib.sha256(value.encode("utf-8")).hexdigest()


def csrf_token(access: str) -> str:
    return hmac.new(access.encode("ascii"), b"pickle-referee:web-csrf:v1", "sha256").hexdigest()


def password_hash(password: str, salt: bytes | None = None) -> str:
    if not 15 <= len(password) <= 128:
        raise ValueError("Password length must be between15 and128 characters")
    salt = secrets.token_bytes(16) if salt is None else salt
    result = hashlib.scrypt(password.encode("utf-8"), salt=salt, n=131072,
                            r=8, p=1, maxmem=268435456, dklen=32)
    return f"scrypt:131072:8:1:{salt.hex()}:{result.hex()}"


def password_matches(password: str, encoded: str) -> bool:
    # Unknown users incur the same KDF as known users; malformed stored hashes fail closed.
    try:
        algorithm, n, r, p, salt, expected = encoded.split(":")
        if (algorithm, n, r, p) != ("scrypt", "131072", "8", "1"):
            return False
        actual = password_hash(password, bytes.fromhex(salt)).rsplit(":", 1)[1]
        return hmac.compare_digest(actual, expected)
    except (ValueError, TypeError):
        return False
