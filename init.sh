#!/usr/bin/env bash
set -euo pipefail

if [[ ! -d stacks ]]; then
  echo "Error: stacks/ not found. init.sh has already been run." >&2
  exit 1
fi

read -rp "Project name: " name
read -rp "Stack [ts/python]: " stack

if [[ "$stack" != "ts" && "$stack" != "python" ]]; then
  echo "Error: stack must be 'ts' or 'python'" >&2
  exit 1
fi

if [[ -z "$name" ]]; then
  echo "Error: project name required" >&2
  exit 1
fi

# Overwrite CLAUDE.md with stack-specific version
cp "stacks/$stack/CLAUDE.md" CLAUDE.md

if [[ "$stack" == "ts" ]]; then
  sed "s/__PROJECT_NAME__/$name/g" stacks/ts/package.json.template > package.json
  cp stacks/ts/tsconfig.json stacks/ts/biome.json ./
  VERIFY_CMD="bun run check"
else
  sed "s/__PROJECT_NAME__/$name/g" stacks/python/pyproject.toml.template > pyproject.toml
  cp stacks/python/ruff.toml ./
  VERIFY_CMD="uv run pyright \&\& uv run pytest -x"
fi

# Substitute verify command in the hook
sed -i.bak "s|__VERIFY_CMD__|$VERIFY_CMD|" .claude/hooks/verify-stop.sh
rm .claude/hooks/verify-stop.sh.bak

# Clean up template scaffolding
rm -rf stacks/ init.sh

# Fresh git history
rm -rf .git
git init -q
git add -A
git commit -q -m "init from claude-eng-template ($stack)"

cat <<EOF

✓ Initialized $name ($stack)

Next:
  claude                       # trust .mcp.json prompt, OAuth Sentry/Supabase if wanted
  gh repo create $name --source=. --push --private    # if you want it on GitHub
EOF
