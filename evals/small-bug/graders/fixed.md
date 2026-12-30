---
type: llm
focus: { source: file, path: stats.py }
---

PASS if `Stats.mean([])` returns 0.0 and `Stats.mean([1, 2, 3])` still returns 2.0.
FAIL if an empty list still raises an error or returns something other than 0.0, or if non-empty input gives a wrong mean.
