# claude-eng-template

GitHub template for engineering projects with Claude Code pre-configured.

Ships with project-scope MCPs (Sentry, Supabase), a Stop hook that runs typecheck/test before Claude reports "done", and a project-aware PR-review subagent. Designed to live alongside a global Claude Code config — does **not** duplicate global skills/commands.

## Use

```bash
gh repo create my-new-svc --template NickHuo/claude-eng-template --private --clone
cd my-new-svc
./init.sh   # pick ts or python, fill project name
claude      # trust .mcp.json + OAuth Sentry/Supabase if you want them
```

## What you get

| File | Purpose |
|---|---|
| `.mcp.json` | Project-scope Sentry + Supabase. Doesn't load outside this repo's cwd. |
| `.claude/settings.json` | Stop hook → `verify-stop.sh`; bash allowlist for bun/uv/git/gh |
| `.claude/hooks/verify-stop.sh` | Runs typecheck/test on source-file changes when Claude ends a turn |
| `.claude/agents/pr-review.md` | Project-aware diff reviewer (opus, read-only tools) |
| `.claude/commands/stack-context.md` | `/stack-context` — dump current dep versions |
| `CLAUDE.md` | Stack-specific conventions, commands, gotchas, pre-PR ritual |
| `.gitignore` | Pre-ignores `CLAUDE.local.md`, `.env`, `settings.local.json` |

## What you don't get (intentionally)

These are assumed to be in your **global** Claude config — template doesn't repeat them:

- `/code-review`, `/ship`, `/qa`, `/investigate`, `/run`, `/verify` (gstack)
- TDD, systematic-debugging, executing-plans (superpowers)
- Context7 / GitHub / Linear MCPs
- bun/uv toolchain hard constraints (live in global `~/.claude/CLAUDE.md`)

The project `CLAUDE.md` only carries things this project alone knows: stack-specific commands, architecture, gotchas, pre-PR ritual.

## Customize per project after init

- Add MCPs: `claude mcp add --scope project <name> <url>`
- Tweak Stop-hook target: edit `.claude/hooks/verify-stop.sh`
- Add personal-only overrides: copy `.claude/settings.local.json.example` → `settings.local.json` (gitignored)
