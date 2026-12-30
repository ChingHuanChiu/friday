#!/usr/bin/env bash
set -euo pipefail

cat > stats.py <<'PY'
class Stats:
    """Summarise samples for the daily report."""

    @staticmethod
    def mean(
        values,
    ):
        """Return the arithmetic mean of the samples."""
        return sum(values) / len(values)
PY

cat > test_stats.py <<'PY'
import unittest

from stats import Stats


class MeanTest(unittest.TestCase):
    def test_mean_of_samples(self):
        self.assertEqual(Stats.mean([1, 2, 3]), 2)


if __name__ == "__main__":
    unittest.main()
PY

git init -q .
git add -A
git -c user.name=eval -c user.email=eval@example.invalid commit -qm "Add stats"
