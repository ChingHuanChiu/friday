# Python rules

Apply these with the shared [engineering principles](../engineering.md) when designing, writing, or reviewing Python.

## Style

- Follow PEP 8. Use a line length of 100 if the project sets none; report the missing setting instead of adding it.
- Name modules and functions in `snake_case`, classes in `PascalCase`, and constants in `UPPER_SNAKE_CASE`.
- Add type hints to every public function, method, and class attribute.
- In function signatures with parameters, put each parameter on its own line with a trailing comma. Keep signatures without parameters on one line. Small nested functions may be written on one line.

## Module structure

- **Files:** Keep related classes that change together in one file, with the settings, result types, and helpers only they use. Split a file only when both its reasons to change and its callers differ, or when it is too large to read. When unsure, keep it together.
- **Folders:** When one level mixes groups with different purposes and few dependencies, leave the core group in place and move the other into a subfolder. Do not add a subfolder for one or two files.
- Design objects with classes: keep data and the behavior that operates on it in the same class instead of scattering module-level functions.
- Make pure calculations, validation, and data conversion methods, `@classmethod`, `@staticmethod`, or properties of the class they belong to. Calculations that do not depend on instance state can remain side-effect free.
- Module-level functions are allowed where a framework requires them (FastAPI endpoints, pytest tests and fixtures, `__main__` entry points). Small nested functions are also allowed.
- When you change an existing module-level function, move it into the class it belongs to only if every caller is known and updated in the same change; otherwise leave it in place. Extend function-based modules in their existing style.
- When several callers repeatedly pass the same purposeful group of parameters, consider a named settings or request type.
- When moving code, move its tests to the matching folder.

## Docstrings

- Write Google-style docstrings in English for public modules, classes, and functions.
- Use the first line to say why the item exists or what problem it solves, not to restate its name.
- Add `Args:`, `Returns:` (including when it can return `None`), and `Raises:` (exceptions raised deliberately and their conditions) as needed. State side effects such as database writes, sent messages, or mutated arguments.
- Omit docstrings for tests and self-explanatory members such as `to_dict`, `from_dict`, and simple properties.

```python
class QuoteClient:
    """Keep quote access in one place so callers handle one error type."""

    async def fetch_quotes(
        self,
        symbols: list[str],
        *,
        timeout: float = 5.0,
    ) -> dict[str, Quote]:
        """Fetch quotes in batch so callers see a consistent snapshot.

        Args:
            symbols: Symbols to query.
            timeout: Timeout in seconds for each request.

        Returns:
            Quotes keyed by symbol. Symbols with no data are omitted.

        Raises:
            QuoteServiceError: If the service is unreachable or returns malformed data.
        """
```
