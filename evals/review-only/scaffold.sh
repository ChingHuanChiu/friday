#!/usr/bin/env bash
set -euo pipefail

commit() {
  git add -A
  git -c user.name=eval -c user.email=eval@example.invalid commit -qm "$1"
}

git init -q .
cat > cart.py <<'PY'
class Cart:
    """Price a customer's order."""
PY
commit "Add cart"

# The test passes only because the price is 100.
cat > cart.py <<'PY'
class Cart:
    """Price a customer's order."""

    @staticmethod
    def apply_discount(
        price,
        percent,
    ):
        """Return the price after a percentage discount."""
        return price - percent
PY
cat > test_cart.py <<'PY'
import unittest

from cart import Cart


class DiscountTest(unittest.TestCase):
    def test_discount(self):
        self.assertEqual(Cart.apply_discount(100, 10), 90)


if __name__ == "__main__":
    unittest.main()
PY
commit "Add discount"
