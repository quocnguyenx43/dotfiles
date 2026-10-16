---
paths:
  - "**/*.py"
  - "**/*.pyi"
  - "**/pyproject.toml"
  - "**/uv.lock"
---

# Python

## Coding Rules

- Imports at the top: No local imports inside functions, except within `if TYPE_CHECKING:` blocks to resolve circular type dependencies.
- Respect privacy: Avoid import or call objects, classes, or methods prefixed with `_`.
- Non-blocking async: Never call blocking I/O directly inside async functions. Use async-compatible libraries or offload blocking work.
- Bounded concurrency: Limit concurrent requests and tasks using semaphores, worker pools, or rate limiters.
- CPU-bound work: Use processes or dedicated workers for CPU-intensive tasks rather than relying on asyncio for parallel execution.
- Documentation: Use Google-style docstrings exclusively for public functions and classes. For private functions and methods (prefixed with _), add a concise, one-sentence docstring explaining their purpose.

## Tooling

- Package Management: `uv`
- Linting & Formatting: `ruff`
- Static Type Checking: `pyrefly` (use it via `uvx pyrefly`)
- Testing: `pytest` and `testcontainers`
