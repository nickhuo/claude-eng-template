# Stack
- Python + uv. Never invoke pip/poetry. (Global rule, restated for emphasis.)

# Commands
- `uv run pyright && uv run pytest -x` — the Stop-hook target (typecheck + fail-fast tests)
- `uv run pytest`                       — full test suite
- `uv run ruff check .`                 — lint
- `uv run ruff format .`                — format
- `uv add <pkg>`                        — install dep
- `uv sync`                             — always after editing pyproject.toml

# Architecture
- (fill in once module boundaries are established)

# Gotchas
- (accumulate here as you discover them)

# Pre-PR ritual
1. `uv run pyright` clean
2. `uv run pytest` clean (not just `-x`)
3. `uv run ruff check .` clean
4. `/code-review` before opening PR
5. Use the `pr-review` subagent for a project-aware second opinion

# Subagent
- `pr-review` — read-only diff reviewer at `.claude/agents/pr-review.md`.

# MCPs available in this repo
- Sentry (errors), Supabase (DB). Other MCPs (GitHub, Context7, Linear) come from global config.
