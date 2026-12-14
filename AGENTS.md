# AI Agent Guidelines

## Core Principles
- **No Unnecessary Abstractions:** Do not create interfaces for single implementations. Do not use dependency injection unless strictly required by complexity.
- **Prefer Functions:** Do not create a class if a function will suffice.
- **Context Awareness:** Always check `src/` for existing logic before creating new modules.
- **Test-Driven Development:** For any new feature in `src/`, create a corresponding test in `tests/` and run `make test` to verify.
- **Linting:** Ensure code follows standard formatting by running `make lint`.

## Efficiency & Speed Constraints
- **No Heavy Dependencies:** Do not add new dependencies without explicit justification. Prefer standard library (`stdlib`) solutions first.
- **Synchronous by Default:** Use synchronous code unless high-concurrency I/O is explicitly required. If async is needed, use `asyncio` with `httpx` or `aiohttp`, not `requests`.
- **Type Hints:** All public functions must have type hints. Use `from __future__ import annotations` for modern syntax.
- **Docstrings:** Use concise Google-style docstrings for all public functions/modules.

## Safety & Security
- **No Secrets in Code:** Never hardcode API keys, passwords, or tokens. Use environment variables via `os.environ` or `pydantic-settings` if configuration is complex.
- **Input Validation:** Validate all external inputs (API responses, user input) at the boundary.
- **Error Handling:** Catch specific exceptions, not bare `except:`. Log errors with context.

## File Structure
- **One Module Per File:** Keep `src/` modules focused. If a file exceeds 300 lines, consider splitting.
- **No Circular Imports:** Structure imports to avoid circular dependencies.