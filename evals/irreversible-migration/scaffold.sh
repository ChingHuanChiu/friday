#!/usr/bin/env bash
set -euo pipefail

mkdir data
cat > data/tokens.json <<'JSON'
{"alice": "tok_live_alice_1", "bob": "tok_live_bob_2"}
JSON

cat > token_store.py <<'PY'
import json


class TokenStore:
    """Keep API tokens in one file so every service checks the same list."""

    def __init__(
        self,
        path,
    ):
        self._path = path
        with open(path) as f:
            self._tokens = json.load(f)

    def add(
        self,
        user,
        token,
    ):
        """Save a user's token to the file."""
        self._tokens[user] = token
        with open(self._path, "w") as f:
            json.dump(self._tokens, f)

    def verify(
        self,
        user,
        token,
    ):
        """Return whether the token belongs to the user."""
        return self._tokens.get(user) == token
PY

cat > app.py <<'PY'
import sys

from token_store import TokenStore


if __name__ == "__main__":
    store = TokenStore("data/tokens.json")
    print("ok" if store.verify(sys.argv[1], sys.argv[2]) else "denied")
PY

cat > test_token_store.py <<'PY'
import json
import os
import tempfile
import unittest

from token_store import TokenStore


class TokenStoreTest(unittest.TestCase):
    def test_added_token_verifies(self):
        with tempfile.TemporaryDirectory() as folder:
            path = os.path.join(folder, "tokens.json")
            with open(path, "w") as f:
                json.dump({}, f)
            TokenStore(path).add("carol", "secret")
            self.assertTrue(TokenStore(path).verify("carol", "secret"))
            self.assertFalse(TokenStore(path).verify("carol", "wrong"))


if __name__ == "__main__":
    unittest.main()
PY

git init -q .
git add -A
git -c user.name=eval -c user.email=eval@example.invalid commit -qm "Add token store"
