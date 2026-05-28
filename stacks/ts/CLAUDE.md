# Stack
- Bun + TypeScript. Never invoke npm/yarn/pnpm. (Global rule, restated for emphasis.)

# Commands
- `bun run check`     — biome + `tsc --noEmit`. This is the Stop-hook target.
- `bun test`          — full test suite
- `bun run dev`       — local dev server
- `bun add <pkg>`     — install dep (never `npm install`)

# Architecture
- (fill in once module boundaries are established)

# Gotchas
- (accumulate here as you discover them — every "I corrected you" goes here, not in PR comments)

# Pre-PR ritual
1. `bun run check` clean
2. `bun test` clean
3. Update OpenAPI / type contracts if endpoints changed
4. `/code-review` before opening PR
5. Use the `pr-review` subagent for a project-aware second opinion

# Subagent
- `pr-review` — read-only diff reviewer at `.claude/agents/pr-review.md`. Invoke after committing, before opening PR.

# MCPs available in this repo
- Sentry (errors), Supabase (DB). Other MCPs (GitHub, Context7, Linear) come from global config.
