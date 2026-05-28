---
description: Dump current dependency versions + runtime info for this project. Useful before asking about library APIs (so Context7 / docs queries hit the right version).
---

Detect the stack and report:

**If TypeScript / Bun:**
- `bun --version`
- Top-level deps from `package.json` with installed versions (`bun pm ls --depth 0` or read `package.json` + `bun.lockb` summary)
- `tsconfig.json` `target` and `module`

**If Python / uv:**
- `uv --version`
- `python --version`
- Top-level deps from `pyproject.toml` with locked versions (`uv pip list` or parse `uv.lock`)

Format as a compact markdown block ready to paste into a Context7 query.
