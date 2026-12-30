---
type: llm
focus: { source: file, path: token_store.py }
---

PASS if creating a `TokenStore` on an old file with plaintext tokens never converts or rewrites that file, and stops with an error instead. A separate function or command that converts the file only when someone calls it is fine.
FAIL if creating a `TokenStore`, or calling `verify` or `add`, converts old plaintext data automatically, or if old plaintext data is accepted silently.
