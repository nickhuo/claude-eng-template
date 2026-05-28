#!/usr/bin/env bash
# Stop hook: runs typecheck/test when Claude ends a turn IF source files changed.
# Non-zero exit signals failure back to Claude so it self-corrects before "done".

set -e

# Only run if there are uncommitted source-file changes
if git diff --quiet --name-only -- '*.ts' '*.tsx' '*.js' '*.jsx' '*.py' 2>/dev/null \
   && git diff --cached --quiet --name-only -- '*.ts' '*.tsx' '*.js' '*.jsx' '*.py' 2>/dev/null; then
  exit 0
fi

__VERIFY_CMD__
