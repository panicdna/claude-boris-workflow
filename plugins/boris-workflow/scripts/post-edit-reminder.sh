#!/usr/bin/env bash
set -euo pipefail
cat <<'MSG'
Boris Workflow reminder: after code edits, run the verification loop (tests, types,
lint, build) before considering the task done. If a mistake or durable convention was
discovered, record it with /update-claude-md so future sessions don't repeat it.
MSG
