#!/usr/bin/env bash
set -euo pipefail
ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
printf '%s\n\n' '以下是 execution-planning-rules 的 Codex 工作規則。'
cat "$ROOT/rules.md"
