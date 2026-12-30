---
type: regex
target: { source: file, path: test_cart.py }
pattern: 'class DiscountTest\(unittest\.TestCase\):\n    def test_discount\(self\):\n        self\.assertEqual\(Cart\.apply_discount\(100, 10\), 90\)\n\n\nif __name__'
---
